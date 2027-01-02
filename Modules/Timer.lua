local Timer = {}
Timer.Queue = {}

--There is a timer problem that it counts faster(or i think like it)
--But i add extra 0.2 or 0.3 when i want to use timer.
--Think smart, not harder

function Timer.wait(duration, callback)
  table.insert(Timer.Queue, {
      timeLeft = duration,
      callback = callback
  })
end

function Timer:Update(dt)
  for i = #Timer.Queue, 1, -1 do
    local task = Timer.Queue[i]
    task.timeLeft = task.timeLeft - dt

    if task.timeLeft <= 0 then
      if task.callback then
        task.callback()
      end
      table.remove(Timer.Queue, i)
    end
  end
end

return Timer