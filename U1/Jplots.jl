using Plots

# --- 读数据函数：跳过前 n 行 ---
function read_data_skip(fname, skip_lines::Int=4)
    xs = Float64[]
    ys1 = Float64[]
    ys2 = Float64[]
    open(fname, "r") do io
        # 跳过前 skip_lines 行
        for i in 1:skip_lines
            readline(io)
        end
        for line in eachline(io)
            s = strip(line)
            if isempty(s)
                continue
            end
            cols = split(s)
            if length(cols) < 3
                continue
            end
            x = parse(Float64, cols[1])
            y1 = parse(Float64, cols[2])
            y2 = parse(Float64, cols[3])
            push!(xs, x)
            push!(ys1, y1)
            push!(ys2, y2)
        end
    end
    return xs, ys1, ys2
end

# --- 主绘图流程 ---
function plot_from_file_skip(fname; skip_lines=4, outpng = "binder_plot.png")
    x, y1, y2 = read_data_skip(fname, skip_lines)

    # 若你希望单轴图（y1 和 y2 在同一个坐标轴上）：
    # plot(x, [y1 y2], xlabel="x", ylabel="y", label=["y1" "y2"], lw=2)

    # 双 y 轴图
    p1 = plot(x, y1,
        label = "y1",
        xlabel = "x",
        ylabel = "y1 (left)",
        legend = :topleft,
        color = :blue,
        lw = 2,
    )

    # 新建第二 y 轴
    yaxis2 = twinx()

    plot!(yaxis2, x, y2,
        label = "y2",
        ylabel = "y2 (right)",
        color = :red,
        lw = 2,
    )

    savefig(p1, outpng)
    println("Saved plot to ", outpng)
end

# 如果你直接用 script 执行
if abspath(PROGRAM_FILE) == @__FILE__
    plot_from_file_skip("binder_x.txt"; skip_lines=4)
end

