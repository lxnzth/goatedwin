local Q0_, Q1_, Q2_, Q3_, Q4_, Q5_, Q6_, Q7_, Q8_, Q9_, Q10_, Q11_, Q12_, Q13_ =
	Vector3.new,
	CFrame.new,
	CFrame.Angles,
	Color3.fromRGB,
	UDim2.fromOffset,
	UDim2.new,
	Vector2.new,
	NumberSequence.new,
	ColorSequence.new,
	Vector3.zero,
	NumberRange.new,
	CFrame.lookAt,
	math.sin,
	math.cos
local VPXSPK = "rbxasset://textures/particles/sparkles_main.dds"
if not game:IsLoaded() then
	game.Loaded:Wait()
end
local function report(a)
	warn("[VisualProX] " .. a)
	pcall(function()
		game:GetService("StarterGui")
			:SetCore("SendNotification", { Title = "VisualProX error", Text = a, Duration = 30 })
	end)
end
xpcall(function()
	local a = _G
	if type(getgenv) == "function" then
		local b, c = pcall(getgenv)
		if b and type(c) == "table" then
			a = c
		end
	end
	if a.VisualProXStop then
		pcall(a.VisualProXStop)
	end
	local function notify(b)
		pcall(function()
			game:GetService("StarterGui")
				:SetCore("SendNotification", { Title = "Visual Pro X", Text = b, Duration = 8 })
		end)
	end
	local b = {}
	local function hook(c, d)
		local e = c:Connect(d)
		table.insert(b, e)
		return e
	end
	local c = a
	c.VisualProXStop = function()
		for d, e in ipairs(b) do
			e:Disconnect()
		end
		if c.VisualProXFrame then
			c.VisualProXFrame:Disconnect()
			c.VisualProXFrame = nil
		end
		local d = game:GetService("RunService")
		d:UnbindFromRenderStep("VisualProXCam")
		d:UnbindFromRenderStep("VisualProXFov")
		d:UnbindFromRenderStep("VisualProX")
	end
	local d, e, f, g, h, i =
		game:GetService("HttpService"),
		game:GetService("Players"),
		game:GetService("RunService"),
		game:GetService("Lighting"),
		game:GetService("UserInputService"),
		game:GetService("TweenService")
	local j = e.LocalPlayer
	local k = j:WaitForChild("PlayerGui")
	local l = k
	if type(gethui) == "function" then
		local m, n = pcall(gethui)
		if m and typeof(n) == "Instance" then
			l = n
		end
	end
	local m, n, o, p, q, r, s, t, u, v, w, x, y, z, A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, Q, R, S, T, U =
		Q3_(120, 190, 255),
		false,
		{
			Wings = true,
			Halo = true,
			Crown = true,
			Orbs = true,
			Horns = false,
			RoyalCrown = false,
			ModelFx = true,
			Outline = false,
			Headless = false,
			Korblox = false,
			ShiftLock = false,
			ShowSL = true,
			Show3P = true,
			ShowPT = true,
			Streamer = false,
			FovOn = false,
			FOV = 70,
			Look = "",
			HideArms = true,
			ThirdPerson = false,
			Skin = false,
			SoundFinish = true,
			SoundLoad = true,
			SoundToggle = true,
			SoundDeath = true,
			SoundKill = true,
		},
		{ Aura = "Nova", WingFx = "Off", WingStyle = "Blade", HaloStyle = "Royal", Skybox = "Off" },
		h.TouchEnabled,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		{},
		{},
		0,
		{ on = true, speed = 2, style = 1, size = 1 },
		{ Cross = { h = 0, s = 0.9, v = 1 } },
		{ AuraFx = "Aura", WingInnate = "WingFx" },
		0,
		0,
		0,
		0,
		{},
		{},
		0,
		false,
		{ presets = {}, auto = 0 },
		"VisualProX",
		"VisualProX/data.json",
		"VisualProX/main.lua",
		writefile ~= nil and readfile ~= nil and isfile ~= nil,
		Color3.new(1, 1, 1),
		math.pi * 2
	local function new(W, X, Y)
		local Z = Instance.new(W)
		for _, aa in pairs(X) do
			Z[_] = aa
		end
		Z.Parent = Y
		return Z
	end
	local aa = {
		Wings = { h = 0.73, s = 0.85, v = 0.28 },
		WingEdge = { h = 0.98, s = 1, v = 1 },
		Halo = { h = 0.12, s = 0.7, v = 1 },
		RoyalCrown = { h = 0.125, s = 0.95, v = 1 },
		WingFx = { h = 0.05, s = 0.9, v = 1 },
		Crown = { h = 0.125, s = 0.95, v = 1 },
	}
	local function colorOf(W)
		local X = E[W]
		return D[W] or D[X] or aa[W] or aa[X]
	end
	local function tint(W, X)
		local Y, Z = colorOf(X), m
		if Y and Y.rb then
			Z = Color3.fromHSV(os.clock() * 0.15 % 1, 0.75, 1)
		elseif Y then
			Z = Color3.fromHSV(Y.h, Y.s, Y.v)
		end
		return Z:Lerp(T, W)
	end
	local function paint(W)
		local X, Y = W.o, tint(W.tone, W.group)
		if X:IsA("BasePart") then
			X.Color = Y
		elseif X:IsA("Highlight") then
			X.OutlineColor = Y
		elseif X:IsA("Light") then
			X.Color = Y
		else
			X.Color = Q8_(Y)
		end
	end
	local function piece(W, X, Y, Z, _, ab)
		local ac = new(
			"Part",
			{
				Size = X,
				Color = tint(Y, W),
				Material = ab or Enum.Material.Neon,
				Anchored = true,
				CanCollide = false,
				CanTouch = false,
				CanQuery = false,
				CastShadow = false,
				Massless = true,
				Transparency = Z,
			},
			r
		)
		new("SpecialMesh", { MeshType = Enum.MeshType.Sphere }, ac)
		table.insert(z, { p = ac, group = W, alpha = Z, cf = _, shown = Z })
		table.insert(A, { o = ac, tone = Y, group = W })
		return ac
	end
	local function emitter(ab, ac, W, X)
		local Y = new(
			"ParticleEmitter",
			{ Texture = VPXSPK, Color = Q8_(tint(ac, X)), LightEmission = 1, Transparency = Q7_(0.2, 1) },
			ab
		)
		for Z, _ in pairs(W) do
			Y[Z] = _
		end
		if X == "WingFx" or X == "WingInnate" then
			local Z = colorOf(X)
			Y.LightEmission = (Z and Z.v < 0.5) and 0 or 0.8
			Y.Transparency = Q7_(0, 1)
		end
		if q then
			Y.Rate *= 0.5
		end
		table.insert(A, { o = Y, tone = ac, group = X, fx = true })
		return Y
	end
	local function addTrail(ab, ac, W, X)
		local Y, Z =
			new("Attachment", { Position = Q0_(0, ac, 0) }, ab), new("Attachment", { Position = Q0_(0, -ac, 0) }, ab)
		local _ = new(
			"Trail",
			{
				Attachment0 = Y,
				Attachment1 = Z,
				Lifetime = W,
				LightEmission = 1,
				Color = Q8_(tint(0, X)),
				Transparency = Q7_(0.2, 1),
				WidthScale = Q7_(1, 0),
			},
			ab
		)
		table.insert(A, { o = _, tone = 0, group = X, fx = true })
		return _, Y, Z
	end
	local ab, ac, W, X, Y, Z, _, ad, ae
	do
		local function fxPreset(af, ag, ah, ai, aj, ak, al)
			return {
				Texture = "rbxasset://textures/particles/" .. af,
				Rate = ag,
				Lifetime = Q10_(ah * 0.6, ah),
				Speed = Q10_(ai * 0.5, ai),
				Size = Q7_(aj, 0),
				Acceleration = Q0_(0, ak, 0),
				SpreadAngle = Q6_(al, al),
				Rotation = Q10_(0, 360),
			}
		end
		local af, ag =
			{
				Inferno = { h = 0.05, s = 0.95, v = 1 },
				Storm = { h = 0.55, s = 0.6, v = 1 },
				Galaxy = { h = 0.74, s = 0.55, v = 1 },
				Sakura = { h = 0.94, s = 0.4, v = 1 },
				Void = { h = 0.77, s = 0.95, v = 0.45 },
				Pixel = { h = 0.14, s = 0.9, v = 1 },
			},
			Q1_(0, -500, 0)
		local function fxPart(ah, ai, aj, ak)
			local al = piece("Wings", ah, ai, 0, aj)
			A[#A].group = "WingFx"
			al.Color = tint(ai, "WingFx")
			if ak then
				al:FindFirstChildOfClass("SpecialMesh"):Destroy()
			end
			return al
		end
		local ah = {
			Blade = { 4.6, 5, 1.8 },
			Angel = { 4.4, 3.8, 0.9 },
			Demon = { 4.8, 3.4, 1.4 },
			Cyber = { 4.6, 3, 1.6 },
			Butterfly = { 4, 3.6, 1.8 },
			Crystal = { 4.4, 4, 1.4 },
		}
		local function wingPoint(ai, aj)
			local ak, al, am, an =
				ai % 2 == 0 and 1 or -1, 1 - aj, ah[p.WingStyle] or ah.Blade, 0.3 + Q12_(B * 2) * 0.24
			local ao = Q1_(ak * 0.35, 0.6, 0.8) * Q2_(0, -ak * an, ak * 0.06)
			return ao * Q0_(
				ak * (2 * al * aj * am[1] * 0.8 + aj * aj * am[1]),
				2 * al * aj * am[2] + aj * aj * am[3],
				0.25
			),
				ak
		end
		local function fxEmitter(ai, aj, ak)
			local al = fxPart(Q0_(0.1, 0.1, 0.1), 0, function()
				return Q1_((wingPoint(aj > 0 and 2 or 1, ai)))
			end)
			z[#z].alpha = 1
			emitter(al, 0.1, ak, "WingFx")
		end
		function ab()
			local ai = p.WingFx
			local aj = af[ai]
			if not aj then
				return
			end
			aa.WingFx = aj
			local ak, al =
				q and 0.5 or 1,
				{
					Inferno = fxPreset("fire_main.dds", 9, 0.6, 0.6, 1.1, 5, 15),
					Storm = fxPreset("sparkles_main.dds", 9, 0.3, 3, 0.55, 0, 180),
					Galaxy = fxPreset("sparkles_main.dds", 6, 1.6, 0.4, 0.55, 0, 180),
					Sakura = fxPreset("sparkles_main.dds", 3, 1.8, 0.5, 0.45, -1.5, 180),
					Void = fxPreset("smoke_main.dds", 6, 1.2, 0.3, 1.4, -2, 40),
					Pixel = fxPreset("sparkles_main.dds", 3, 1, 1, 0.35, 2, 30),
				}
			for am = -1, 1, 2 do
				for an, ao in ipairs(q and { 0.35, 0.75 } or { 0.2, 0.4, 0.6, 0.8, 1 }) do
					fxEmitter(ao, am, al[ai])
				end
				local an = fxPart(Q0_(0.12, 0.7, 0.12), 0.2, function()
					return Q1_((wingPoint(am > 0 and 2 or 1, 1)))
				end)
				addTrail(an, 0.35, 0.6, "WingFx")
			end
			if ai == "Inferno" then
				for am = -1, 1, 2 do
					for an, ao in ipairs({ 0.25, 0.55, 0.85 }) do
						fxEmitter(ao, am, fxPreset("fire_main.dds", 18, 0.7, 1, 1.4, 7, 20))
					end
					fxEmitter(0.6, am, fxPreset("sparkles_main.dds", 20, 1.6, 4, 0.22, 3, 90))
				end
				for am = 1, 24 * ak do
					fxPart(Q0_(0.09, 0.22, 0.09), (am % 3) * 0.3, function()
						local an, ao = (B * 0.7 + am * 0.137) % 1, wingPoint(am, (am * 0.31) % 1)
						return Q1_(ao + Q0_(Q12_(B * 4 + am) * 0.3, an * 2.4 - 0.6, 0.1)) * Q2_(
							0,
							0,
							Q12_(B * 5 + am) * 0.5
						)
					end)
				end
			elseif ai == "Storm" then
				local am = Random.new()
				for an = 1, q and 4 or 6 do
					local ao, ap, aq = {}, -1, false
					local function refresh()
						local ar = math.floor(B * 12) + an * 0.01
						if ar == ap then
							return
						end
						ap = ar
						aq = am:NextNumber() < 0.55
						local as, au = wingPoint(an, am:NextNumber(0.1, 0.6)), wingPoint(an, am:NextNumber(0.6, 1))
						for av = 0, 5 do
							local aw = (av == 0 or av == 5) and 0 or 0.45
							ao[av] = as:Lerp(au, av / 5) + Q0_(am:NextNumber(-aw, aw), am:NextNumber(-aw, aw), 0)
						end
					end
					for ar = 1, 5 do
						local as
						local au = fxPart(Q0_(0.07, 0.07, 1), 0.55, function()
							refresh()
							if not aq then
								return ag
							end
							local au, av, aw = ao[ar - 1], ao[ar], z[as].p:FindFirstChildOfClass("SpecialMesh")
							if aw then
								aw.Scale = Q0_(1, 1, (av - au).Magnitude * 1.4)
							end
							return Q11_((au + av) / 2, av)
						end)
						as = #z
					end
				end
				for an = -1, 1, 2 do
					fxEmitter(0.9, an, fxPreset("sparkles_main.dds", 25, 0.35, 8, 0.3, 0, 180))
				end
			elseif ai == "Galaxy" then
				for am = 1, 36 * ak do
					local an = am % 6 == 0 and 0.2 or 0.09
					fxPart(Q0_(an, an, an), (am % 4) * 0.25, function()
						local ao, ap = wingPoint(am, (am * 0.618) % 1), B * (1 + (am % 3) * 0.5) + am
						return Q1_(ao + Q0_(Q13_(ap) * 0.6, Q12_(ap) * 0.6, Q12_(ap * 2) * 0.3))
					end)
				end
				for am = -1, 1, 2 do
					fxEmitter(0.5, am, fxPreset("smoke_main.dds", 6, 2, 0.4, 2.2, 0, 180))
					fxEmitter(0.8, am, fxPreset("sparkles_main.dds", 14, 1.4, 1, 0.45, 0, 180))
				end
			elseif ai == "Sakura" then
				for am = 1, 30 * ak do
					fxPart(Q0_(0.24, 0.16, 0.03), (am % 3) * 0.25, function()
						local an, ao = (B * 0.28 + am * 0.173) % 1, wingPoint(am, (am * 0.43) % 1)
						return Q1_(ao + Q0_(Q12_(B * 2 + am) * 0.7, -an * 4.5, an * 2)) * Q2_(
							B * 2 + am,
							B + am,
							B * 1.5
						)
					end)
				end
				for am = -1, 1, 2 do
					fxEmitter(0.7, am, fxPreset("sparkles_main.dds", 8, 2, 0.6, 0.35, -2, 180))
				end
			elseif ai == "Void" then
				for am = 1, 30 * ak do
					fxPart(Q0_(0.08, 0.6, 0.08), 0, function()
						local an, ao, ap =
							(B * 0.8 + am * 0.211) % 1,
							wingPoint(am, (am * 0.37) % 1),
							Q0_(Q13_(am * 2.4), Q12_(am * 2.4), 0)
						return Q11_(ao + ap * (1 - an) * 2, ao + Q0_(0, 0, 0.01)) * Q2_(math.pi / 2, 0, 0)
					end)
				end
				for am = -1, 1, 2 do
					fxEmitter(0.4, am, fxPreset("smoke_main.dds", 10, 1.8, 0.5, 2, -1, 180))
					fxEmitter(0.85, am, fxPreset("smoke_main.dds", 10, 1.4, 0.8, 1.2, -2, 90))
				end
			elseif ai == "Pixel" then
				for am = 1, 34 * ak do
					local an = am % 4 == 0 and 0.22 or 0.13
					fxPart(Q0_(an, an, an), (am % 3) * 0.3, function()
						local ao = math.floor(((B * 0.6 + am * 0.149) % 1) * 9) / 9
						return Q1_(wingPoint(am, (am * 0.29) % 1) + Q0_(0, ao * 2.2, ao * 0.6))
					end, true)
				end
			end
		end
		local ai = {}
		function ai.Blade()
			local function hingeFor(aj, ak, al)
				local am = {}
				return function(an)
					local ao = am[an]
					if not ao or ao.at ~= B then
						local ap = Q12_(B * 2 - al)
						local aq = 0.3 + ap * 0.24
						ao = { at = B, cf = Q1_(an * 0.35, aj, 0.7) * Q2_(0, -an * aq, an * (ak + ap * 0.09)) }
						am[an] = ao
					end
					return ao.cf
				end
			end
			local function blade(aj, ak, al, am, an, ao, ap, aq, ar)
				local as, au = Q1_(al + Q0_(0, 0, ap)), Q1_(0, -an / 2, 0)
				local function pose()
					return aj(ak) * as * Q2_(0, 0, ak * (am + Q12_(B * 2 - aq) * 0.08)) * au
				end
				local av, aw =
					piece("Wings", Q0_(ao, an, 0.09), 0, 0, pose, Enum.Material.SmoothPlastic),
					Q1_(ak * ao * 0.36, -an * 0.04, -0.01)
				local ax = piece("Wings", Q0_(0.055, an * 0.94, 0.11), 0, 0, function()
					return pose() * aw
				end)
				A[#A].group = "WingEdge"
				ax.Color = tint(0, "WingEdge")
				if ar and not q then
					addTrail(ax, an * 0.45, 0.3, "WingEdge")
				end
				return av
			end
			local function wing(aj, ak, al, am, an, ao)
				local function bone(ap)
					local aq = 1 - ap
					return Q0_(ak * (3.6 * aq * ap + 4.3 * ap * ap), 4.6 * aq * ap + 1.7 * ap * ap, 0) * al
				end
				for ap = 1, am do
					local aq = (ap - 0.5) / am
					local ar, as = (1.3 + 3.1 * aq ^ 1.4) * al, math.rad(4 + 100 * aq ^ 1.6)
					local au = blade(aj, ak, bone(aq), as, ar, 0.42 * al, ap * 0.006, an + aq * 2, ao and ap >= am - 1)
				end
				if ao and not q then
					for ap = 1, 8 do
						local aq = (ap - 0.5) / 8
						blade(
							aj,
							ak,
							bone(aq),
							math.rad(8 + 80 * aq ^ 1.5),
							(0.8 + 1.4 * aq) * al,
							0.4,
							0.14,
							an + aq * 2
						)
					end
				end
				local ap = q and 5 or 8
				for aq = 1, ap do
					local ar, as = bone((aq - 1) / ap), bone(aq / ap)
					local au, av = Q11_((ar + as) / 2, as), (0.3 - aq / ap * 0.17) * al
					piece("Wings", Q0_(av, av, (as - ar).Magnitude * 1.5), 0.08, 0, function()
						local aw = aj(ak)
						return aw * au + aw.LookVector * -0.2
					end, Enum.Material.Metal)
				end
				if ao then
					blade(aj, ak, bone(1), math.rad(170), 1.2 * al, 0.2, -0.05, an)
				end
			end
			local aj, ak = hingeFor(0.7, 0.06, 0), hingeFor(-0.1, -0.12, 0.7)
			for al = -1, 1, 2 do
				wing(aj, al, 1.1, q and 9 or 12, 0, true)
				wing(ak, al, 0.62, q and 5 or 7, 0.7, false)
			end
		end
		local function shape(aj, ak, al, am, an, ao, ap)
			local aq = piece(aj, ak, al, 0, am, ap or (ao and Enum.Material.Neon or Enum.Material.SmoothPlastic))
			if ao then
				A[#A].group = ao
				aq.Color = tint(al, ao)
			end
			if an then
				aq:FindFirstChildOfClass("SpecialMesh"):Destroy()
			end
			return aq
		end
		local function hingeAt(aj)
			local ak = Q12_(B * 2)
			return Q1_(aj * 0.35, 0.6, 0.75) * Q2_(0, -aj * (0.3 + ak * 0.24), aj * (0.06 + ak * 0.09))
		end
		local aj = {}
		local function solid(ak, al, am, an, ao, ap, aq)
			local ar = new(
				ak,
				{
					Size = am,
					Color = tint(an, ap or al),
					Anchored = true,
					CanCollide = false,
					CanTouch = false,
					CanQuery = false,
					CastShadow = false,
					Massless = true,
					Material = ap and Enum.Material.Neon or Enum.Material.SmoothPlastic,
				},
				nil
			)
			for as, au in pairs(aq or {}) do
				ar[as] = au
			end
			ar.Parent = r
			table.insert(z, { p = ar, group = al, alpha = ar.Transparency, cf = ao, shown = ar.Transparency })
			table.insert(A, { o = ar, tone = an, group = ap or al })
			return ar
		end
		function aj.tri(ak, al, am, an, ao, ap, aq)
			local ar, as, au = am - al, an - al, an - am
			if ar:Cross(as).Magnitude < 0.002 then
				return
			end
			local av, aw, ax = ar:Dot(ar), as:Dot(as), au:Dot(au)
			if av > aw and av > ax then
				an, al = al, an
			elseif aw > ax and aw > av then
				al, am = am, al
			end
			ar, as, au = am - al, an - al, an - am
			local ay = as:Cross(ar).Unit
			local az, aA = au:Cross(ay).Unit, au.Unit
			local aB = math.abs(ar:Dot(az))
			for aC, aD in ipairs({
				{ CFrame.fromMatrix((al + am) / 2, ay, az, aA), math.abs(ar:Dot(aA)) },
				{ CFrame.fromMatrix((al + an) / 2, -ay, az, -aA), math.abs(as:Dot(aA)) },
			}) do
				local aE = aD[1]
				solid("WedgePart", ak, Q0_(0.04, aB, aD[2]), ao, function()
					return ap() * aE
				end, aq)
			end
		end
		function aj.rod(ak, al, am, an, ao, ap, aq)
			local ar = Q11_((al + am) / 2, am) * Q2_(0, math.pi / 2, 0)
			solid("Part", ak, Q0_((am - al).Magnitude + an * 0.35, an, an), ao, function()
				return ap() * ar
			end, aq, { Shape = Enum.PartType.Cylinder })
		end
		function aj.curve(ak, al, am, an)
			return function(ao)
				local ap = 1 - ao
				return ak * (ap * ap * ap) + al * (3 * ap * ap * ao) + am * (3 * ap * ao * ao) + an * (ao * ao * ao)
			end
		end
		function aj.tube(ak, al, am, an, ao, ap, aq, ar)
			for as = 1, am do
				aj.rod(ak, al((as - 1) / am), al(as / am), an + (ao - an) * (as - 0.5) / am, ap, aq, ar)
			end
		end
		function aj.fill(ak, al, am, an, ao, ap, aq)
			for ar = 1, an do
				local as, au, av, aw = al((ar - 1) / an), al(ar / an), am((ar - 1) / an), am(ar / an)
				aj.tri(ak, as, au, av, ao, ap, aq)
				aj.tri(ak, au, aw, av, ao, ap, aq)
			end
		end
		local function V(ak, al, am)
			return Q0_(ak, al, am or 0)
		end
		local function wingPose(ak)
			return function()
				return hingeAt(ak)
			end
		end
		local function feather(ak, al, am, an, ao)
			local ap = am - al
			local aq, ar = Q0_(-ap.Y, ap.X, 0).Unit * an / 2, al + ap * 0.55
			aj.tri("Wings", al, ar + aq, am, ao, ak)
			aj.tri("Wings", al, am, ar - aq, math.max(0, ao - 0.12), ak)
		end
		function ai.Angel()
			for ak = -1, 1, 2 do
				local al, am = wingPose(ak), V(ak, 1, 1)
				local an, ao =
					aj.curve(V(0, 0) * am, V(0.9, 2.6) * am, V(2.7, 2.7) * am, V(4.9, 3) * am),
					{ { 12, 2.9, 0.52, 0, 0.6 }, { 10, 1.8, 0.5, 0.07, 0.78 }, { 8, 0.95, 0.46, 0.14, 0.95 } }
				for ap, aq in ipairs(ao) do
					local ar = q and math.ceil(aq[1] * 0.65) or aq[1]
					for as = 1, ar do
						local au = as / ar
						local av, aw, ax =
							math.rad(4 + 78 * au ^ 2.2),
							aq[2] * (0.5 + 0.6 * Q12_(au * 2.2)),
							an(au) + V(0, 0, aq[4] + as * 0.006)
						feather(al, ax, ax + V(ak * Q12_(av) * aw, -Q13_(av) * aw), aq[3], aq[5])
					end
				end
				local ap =
					aj.curve(V(0, 0, 0.18) * am, V(0.9, 2.6, 0.18) * am, V(2.7, 2.7, 0.18) * am, V(4.9, 3, 0.18) * am)
				aj.tube("Wings", ap, q and 8 or 14, 0.24, 0.05, 0.9, al)
			end
		end
		function ai.Demon()
			for ak = -1, 1, 2 do
				local al, am = wingPose(ak), V(ak, 1, 1)
				local an, ao, ap, aq =
					V(0, 0),
					V(1.9, 2.5) * am,
					{ V(5.4, 3.3) * am, V(4.9, 0.9) * am, V(3.4, -0.9) * am, V(1.5, -1.5) * am, V(0.15, -0.6) * am },
					q and 4 or 7
				for ar = 1, #ap - 1 do
					local as, au = ap[ar], ap[ar + 1]
					local av = (as + au) / 2 + (ao - (as + au) / 2) * 0.42
					local aw = aj.curve(as, as:Lerp(av, 0.67), au:Lerp(av, 0.67), au)
					for ax = 1, aq do
						aj.tri("Wings", ao + V(0, 0, 0.02), aw((ax - 1) / aq), aw(ax / aq), 0.02 + ar * 0.05, al)
					end
					aj.tube("Wings", aw, aq, 0.055, 0.055, 0, al, "WingEdge")
				end
				aj.tri("Wings", an, ao, ap[5], 0.06, al)
				for ar = 1, 4 do
					local as = ap[ar]
					local au = aj.curve(ao, ao:Lerp(as, 0.33) + V(0, 0.35), ao:Lerp(as, 0.7) + V(0, 0.3), as)
					aj.tube("Wings", au, q and 4 or 7, 0.2, 0.05, 0.14, al)
				end
				local ar = aj.curve(an, V(0.3, 1.6) * am, V(1.1, 2.6) * am, ao)
				aj.tube("Wings", ar, q and 5 or 9, 0.4, 0.24, 0.1, al)
				local as = aj.curve(ao, V(1.9, 3.5) * am, V(2.4, 3.9) * am, V(2.9, 3.6) * am)
				aj.tube("Wings", as, 6, 0.17, 0.02, 0.1, al, "WingEdge")
			end
		end
		function ai.Cyber()
			for ak = -1, 1, 2 do
				local al = V(ak, 1, 1)
				for am = 1, 6 do
					local an = math.rad(78 - (am - 1) * 27)
					local ao, ap, aq, ar =
						V(Q13_(an), Q12_(an)) * al, V(-Q12_(an), Q13_(an)) * al, 3.9 - math.abs(am - 2.5) * 0.45, 0.5
					local as = V(0.9, 1) * al + ao * 0.5
					local function pose()
						return hingeAt(ak) * Q1_(ao * (Q12_(B * 2.4 - am * 0.6) * 0.13))
					end
					local au, av, aw, ax, ay =
						as + ap * ar * 0.25,
						as + ao * aq * 0.3 + ap * ar * 0.55,
						as + ao * aq,
						as + ao * aq * 0.72 - ap * ar * 0.45,
						as - ap * ar * 0.2
					aj.tri("Wings", au, av, aw, 0.14, pose)
					aj.tri("Wings", au, aw, ax, 0.02, pose)
					aj.tri("Wings", au, ax, ay, 0.08, pose)
					aj.rod("Wings", av, aw, 0.07, 0, pose, "WingEdge")
					aj.rod("Wings", aw, ax, 0.07, 0, pose, "WingEdge")
					local az = V(0, 0, 0.06)
					aj.rod("Wings", as + ao * 0.25 + az, as + ao * aq * 0.66 + az, 0.05, 0.3, pose, "WingEdge")
				end
				local am = wingPose(ak)
				for an = 1, 6 do
					local ao, ap, aq = an / 6 * U, (an + 1) / 6 * U, V(0.9, 1) * al
					aj.rod(
						"Wings",
						aq + V(Q13_(ao), Q12_(ao)) * 0.5,
						aq + V(Q13_(ap), Q12_(ap)) * 0.5,
						0.09,
						0.2,
						am,
						"WingEdge"
					)
				end
			end
		end
		function ai.Butterfly()
			for ak = -1, 1, 2 do
				local al, am = wingPose(ak), V(ak, 1, 1)
				local function P(an, ao, ap)
					return V(an, ao, ap) * am
				end
				local an, ao =
					{
						{
							P(0, 0.5),
							aj.curve(P(0, 0.5), P(0.7, 3.7), P(3, 5), P(4.7, 4.1)),
							aj.curve(P(0, 0.5), P(1.6, 0.3), P(4.4, 0.6), P(4.7, 4.1)),
						},
						{
							P(0, 0.2),
							aj.curve(P(0, 0.2), P(1.6, 0.5), P(3.8, 0.2), P(2.9, -1.6)),
							aj.curve(P(0, 0.2), P(0.1, -1.4), P(1.4, -3), P(2.9, -1.6)),
						},
					},
					q and 7 or 12
				for ap, aq in ipairs(an) do
					local ar, as, au = aq[1], aq[2], aq[3]
					aj.fill("Wings", as, au, ao, 0.05, al)
					aj.tube("Wings", as, ao, 0.1, 0.07, 0, al, "WingEdge")
					aj.tube("Wings", au, ao, 0.1, 0.07, 0, al, "WingEdge")
					for av, aw in ipairs({ 0.25, 0.5, 0.75 }) do
						local ax, ay = as(0.82):Lerp(au(0.82), aw), V(0, 0, 0.05)
						local az =
							aj.curve(ar + ay, ar:Lerp(ax, 0.3) + ay, ar:Lerp(ax, 0.65) + V(0, 0.2, 0.05), ax + ay)
						aj.tube("Wings", az, 5, 0.05, 0.02, 0.45, al, "WingEdge")
						local aA = ax:Lerp(ar, -0.06)
						aj.rod("Wings", aA + V(-0.07, 0, 0.06), aA + V(0.07, 0, 0.06), 0.16, 0.9, al, "WingEdge")
					end
				end
			end
		end
		function ai.Crystal()
			for ak = -1, 1, 2 do
				local al, am = V(ak, 1, 1), q and 6 or 8
				for an = 1, am do
					local ao = (an - 1) / (am - 1)
					local ap = math.rad(80 - ao * 140)
					local aq, ar, as =
						V(Q13_(ap), Q12_(ap)) * al, V(-Q12_(ap), Q13_(ap)) * al, 2.8 - math.abs(ao - 0.3) * 1.8
					local au = V(0.4, 0.8) * al + aq * (an % 2 == 0 and 1 or 0.75)
					local function pose()
						return hingeAt(ak) * Q1_(aq * (Q12_(B * 2.2 + an * 0.9) * 0.14))
					end
					local av, aw, ax, ay =
						au + aq * as,
						au + aq * as * 0.35 + ar * 0.27,
						au + aq * as * 0.35 - ar * 0.27,
						au + aq * as * 0.4 + V(0, 0, 0.14)
					aj.tri("Wings", au, aw, ay, 0.15, pose)
					aj.tri("Wings", aw, av, ay, 0.55, pose)
					aj.tri("Wings", av, ax, ay, 0.3, pose)
					aj.tri("Wings", ax, au, ay, 0, pose)
					for az, aA in ipairs({ { au, aw }, { aw, av }, { av, ax }, { ax, au } }) do
						aj.rod("Wings", aA[1], aA[2], 0.035, 0.6, pose, "WingEdge")
					end
				end
			end
		end
		function ac()
			local ak = ai[p.WingStyle] or ai.Blade
			ak()
		end
		local function ring(ak, al, am, an, ao, ap, aq)
			if q then
				al = math.ceil(al * (ak == "Halo" and 0.75 or 0.5))
			end
			local ar = 2 * am * Q12_(math.pi / al)
			for as = 1, al do
				local au = as / al * U
				solid(
					"Part",
					ak,
					Q0_(ar + an * 0.3, an, an),
					ao,
					function()
						local av, aw, ax = aq()
						local ay = am * (ax or 1) * Q13_(math.pi / al)
						return av * Q2_(0, au + aw, 0) * Q1_(ay, 0, 0) * Q2_(0, math.pi / 2, 0)
					end,
					ak == "Halo" and ao < 0.5 and "Halo" or nil,
					{ Shape = Enum.PartType.Cylinder, Material = Enum.Material.Neon, Transparency = ap }
				)
			end
		end
		W = "Crown"
		local function voxel(ak, al, am, an, ao)
			local ap = piece(W, ak, al, 0, am, ao or Enum.Material.SmoothPlastic)
			ap:FindFirstChildOfClass("SpecialMesh"):Destroy()
			if an then
				ap.Color = an
				table.remove(A)
			end
			return ap
		end
		function X()
			local ak = 0.14
			local al, am, an, ao, ap = ak * 4, { 6, 3, 4, 5, 7, 5, 4, 3 }, Q3_(220, 20, 50), Q3_(30, 90, 255), W
			local function base()
				return Q1_(0, 2.05 + (ap == "RoyalCrown" and I or 0) + math.floor(Q12_(B * 2) * 2 + 0.5) * 0.025, 0)
			end
			local function block(aq, ar, as, au, av, aw, ax, ay)
				local az = Q2_(0, aq * U / 4, 0) * Q1_(ar, as, -al - au)
				voxel(av, aw, function()
					return base() * az
				end, ax, ay)
			end
			for aq = 0, 3 do
				for ar, as in ipairs(am) do
					block(aq, -al + (ar - 1) * ak, as * ak / 2, 0, Q0_(ak, as * ak, ak), 0)
					if ar == 1 or ar == 5 then
						block(aq, -al + (ar - 1) * ak, as * ak - ak / 2, 0.01, Q0_(ak, ak, ak), 0.6)
					end
				end
				block(aq, 0, ak / 2, 0.03, Q0_(al * 2, ak, ak), 0.35)
				block(aq, 0, ak * 2, 0.05, Q0_(ak, ak * 2, ak), 0, an, Enum.Material.Neon)
				block(aq, -ak * 2.5, ak * 2, 0.05, Q0_(ak, ak, ak), 0, ao, Enum.Material.Neon)
			end
			local aq, ar, as, au = Q3_(255, 205, 40), Q3_(255, 250, 190), Q1_(0, -500, 0), q and 6 or 12
			for av = 1, au do
				local aw = av / au * U
				voxel(Q0_(0.09, 0.09, 0.09), 0, function()
					local ax = math.floor(((B * 0.55 + av * 0.37) % 1) * 8) / 8
					if ax > 0.8 then
						return as
					end
					return base() * Q1_(Q13_(aw) * 0.95, ax * 1.3, Q12_(aw) * 0.95)
				end, av % 2 == 0 and aq or ar, Enum.Material.Neon)
			end
			local av = { Q0_(-0.95, 0.9, -0.4), Q0_(0.9, 0.55, -0.7), Q0_(0.6, 1.15, 0.7), Q0_(-0.7, 0.3, 0.85) }
			for aw, ax in ipairs(av) do
				for ay, az in ipairs({ Q0_(0.27, 0.07, 0.07), Q0_(0.07, 0.27, 0.07) }) do
					voxel(az, 0, function()
						if math.floor(B * 4 + aw) % 4 > 1 then
							return as
						end
						return base() * Q1_(ax)
					end, ar, Enum.Material.Neon)
				end
			end
		end
		local function haloTop()
			return Q1_(0, 3.55 + G + Q12_(B * 2) * 0.07, 0) * Q2_(0.2, 0, 0)
		end
		local ak = {}
		local function V3(al, am, an)
			return Q0_(al, am, an)
		end
		local function polar(al, am, an)
			return V3(Q13_(al) * am, an or 0, Q12_(al) * am)
		end
		function Y(al, am)
			return function()
				local an = haloTop() * Q2_(0, B * al, 0)
				if am then
					an *= Q1_(0, Q12_(B * 3 + am) * 0.1, 0)
				end
				return an
			end
		end
		local function jewel(al, am, an)
			local ao, ap = V3(0, al * 1.4, 0), V3(0, -al * 1.4, 0)
			for aq = 0, 3 do
				local ar, as, au = polar(aq * U / 4, al), polar((aq + 1) * U / 4, al), am + (aq % 2) * 0.3
				aj.tri("Halo", ao, ar, as, au, an, "Halo")
				aj.tri("Halo", ap, ar, as, math.max(0, au - 0.15), an, "Halo")
			end
		end
		local function orbit(al, am, an, ao)
			return function()
				return haloTop() * Q2_(0, B * an, 0) * Q1_(polar(am, al, Q12_(B * 3 + ao) * 0.15)) * Q2_(0, B * 2.5, 0)
			end
		end
		function ak.Royal()
			ring("Halo", 48, 1.05, 0.13, 0.15, 0, function()
				return haloTop(), 0
			end)
			ring("Halo", 48, 0.9, 0.035, 0.8, 0, function()
				return haloTop(), 0
			end)
			ring("Halo", 56, 1.55, 0.035, 0.4, 0.15, function()
				return haloTop(), 0
			end)
			local al = Y(0.5)
			for am = 1, 12 do
				local an, ao = am / 12 * U, am % 2 == 0 and 0.62 or 0.32
				local ap, aq, ar = polar(an - 0.17, 1.07, 0.04), polar(an + 0.17, 1.07, 0.04), polar(an, 1.3, ao)
				aj.tri("Halo", ap, aq, ar, 0.25, al, "Halo")
				aj.rod("Halo", ap, ar, 0.04, 0.85, al)
				aj.rod("Halo", ar, aq, 0.04, 0.85, al)
			end
			for am = 1, 4 do
				jewel(0.11, 0.2, orbit(1.55, am / 4 * U, -0.8, am * 1.6))
			end
		end
		function ak.Angel()
			ring("Halo", 64, 1.05, 0.2, 0.55, 0, function()
				return haloTop(), 0
			end)
			ring("Halo", 56, 1.05, 0.38, 0.2, 0.75, function()
				return haloTop(), 0
			end)
			ring("Halo", 64, 1.36, 0.03, 0.8, 0.2, function()
				return haloTop(), 0
			end)
			local al = Y(0.3)
			for am = 1, 16 do
				local an, ao = am / 16 * U, am % 2 == 0 and 0.6 or 0.3
				aj.tri("Halo", polar(an - 0.035, 1.42), polar(an + 0.035, 1.42), polar(an, 1.42 + ao), 0.6, al, "Halo")
			end
		end
		function ak.Swords()
			ring("Halo", 48, 0.85, 0.06, 0.2, 0, function()
				return haloTop(), 0
			end)
			ring("Halo", 48, 0.72, 0.025, 0.7, 0.2, function()
				return haloTop(), 0
			end)
			for al = 1, 8 do
				local function pose()
					return haloTop() * Q2_(0, al / 8 * U + B * 0.7, 0) * Q1_(1.55, 0.25 + Q12_(B * 3 + al) * 0.1, 0)
				end
				local am = V3(0, 0.3, 0)
				for an, ao in ipairs({ -1, 1 }) do
					local ap = V3(0, 0.3, ao * 0.1)
					aj.tri("Halo", am, ap, V3(0, -0.45, ao * 0.075), ao > 0 and 0.55 or 0.3, pose, "Halo")
					aj.tri("Halo", am, V3(0, -0.45, ao * 0.075), V3(0, -0.72, 0), ao > 0 and 0.55 or 0.3, pose, "Halo")
				end
				aj.rod("Halo", V3(0, 0.32, -0.2), V3(0, 0.32, 0.2), 0.07, 0.85, pose)
				aj.rod("Halo", V3(0, 0.32, 0), V3(0, 0.58, 0), 0.055, 0.1, pose, "Halo")
				jewel(0.055, 0.6, function()
					return pose() * Q1_(0, 0.66, 0)
				end)
			end
		end
		function ak.Atom()
			for al = 1, 3 do
				local function plane()
					return haloTop() * Q2_(0, al * U / 3 + B * 0.6, 0) * Q2_(0.75, 0, 0)
				end
				ring("Halo", 48, 1.3, 0.04, 0.15 * al, 0, function()
					return plane(), 0
				end)
				for am = 0, 3 do
					local an = 0.2 - am * 0.045
					solid("Part", "Halo", V3(an, an, an), 0.7, function()
						local ao = B * 4 + al * 2 - am * 0.17
						return plane() * Q1_(polar(ao, 1.3))
					end, "Halo", { Shape = Enum.PartType.Ball, Transparency = am * 0.2 })
				end
			end
			jewel(0.2, 0.35, Y(2, 0))
		end
		function ak.Demon()
			ring("Halo", 48, 1.05, 0.12, 0, 0, function()
				return haloTop(), 0
			end)
			ring("Halo", 48, 0.9, 0.035, 0.5, 0.2, function()
				return haloTop(), 0
			end)
			local al = Y(-0.6)
			for am = 1, 10 do
				local an, ao = am / 10 * U, am % 2 == 0 and 1 or 0.6
				local ap = aj.curve(
					polar(an, 1.07),
					polar(an, 1.55 * ao + 0.4 * (1 - ao), 0.15),
					polar(an + 0.12, 1.55 * ao + 0.4, 0.5 * ao),
					polar(an + 0.3, 1.3, 0.95 * ao)
				)
				aj.tube("Halo", ap, q and 4 or 6, 0.15 * ao + 0.03, 0.015, 0.05, al, "Halo")
			end
		end
		function ak.Clock()
			ring("Halo", 64, 1.4, 0.08, 0.25, 0, function()
				return haloTop(), 0
			end)
			ring("Halo", 56, 1.2, 0.025, 0.7, 0, function()
				return haloTop(), 0
			end)
			local al = Y(0)
			for am = 1, 12 do
				local an, ao = am / 12 * U, am % 3 == 0 and 0.32 or 0.15
				aj.rod("Halo", polar(an, 1.17 - ao), polar(an, 1.17), am % 3 == 0 and 0.07 or 0.035, 0.75, al)
			end
			for am, an in ipairs({ 1.05, 0.7 }) do
				local ao, ap = Y(am == 1 and -2.5 or -0.5), 0.03 * am
				aj.tri("Halo", V3(0, ap, -0.08), V3(0, ap, 0.08), V3(an, ap, 0), 0.15 * am, ao, "Halo")
				aj.tri("Halo", V3(0, ap, -0.08), V3(0, ap, 0.08), V3(-0.2, ap, 0), 0.15 * am, ao, "Halo")
			end
			jewel(0.08, 0.8, Y(1))
			ring("Halo", 56, 1.7, 0.025, 0, 0.3, function()
				return haloTop(), 0
			end)
		end
		function Z()
			if not o.ModelFx then
				return
			end
			local al = Q0_
			local function anchor(am, an)
				return solid("Part", am, al(0.1, 0.1, 0.1), 0, an, nil, { Transparency = 1 })
			end
			local function spray(am, an, ao, ap, aq)
				emitter(anchor(am, ap), aq or 0.15, ao, an)
			end
			local function bit(am, an, ao, ap, aq, ar)
				return solid(ar or "Part", am, ao, ap, aq, an)
			end
			local function onWing(am, an, ao, ap)
				local aq = Q1_(am * an, ao, ap or 0.2)
				return function()
					return hingeAt(am) * aq
				end
			end
			local am, an =
				p.WingStyle,
				{
					Blade = { h = 0.98, s = 0.95, v = 1 },
					Angel = { h = 0.13, s = 0.4, v = 1 },
					Demon = { h = 0.03, s = 0.95, v = 1 },
					Cyber = { h = 0.52, s = 0.85, v = 1 },
					Butterfly = { h = 0.86, s = 0.55, v = 1 },
					Crystal = { h = 0.55, s = 0.45, v = 1 },
				}
			aa.WingInnate = an[am] or an.Blade
			local ao, ap =
				q and 0.5 or 1,
				{ Blade = { 4.8, 6.2 }, Angel = { 4.9, 3 }, Demon = { 5.4, 3.3 }, Cyber = { 4.4, 3.4 }, Butterfly = {
					4.7,
					4.1,
				}, Crystal = {
					3,
					1.8,
				} }
			local aq = ap[am] or ap.Blade
			for ar = -1, 1, 2 do
				local as = anchor("Wings", onWing(ar, aq[1], aq[2]))
				addTrail(as, 0.25, 0.55, "WingInnate")
				if am == "Blade" then
					for au, av in ipairs({ 0.35, 0.65, 0.95 }) do
						spray(
							"Wings",
							"WingInnate",
							fxPreset("sparkles_main.dds", 7, 0.9, 1.5, 0.3, -3, 40),
							onWing(ar, 4.5 * av, 0.6 + 6 * av * (1 - av * 0.4))
						)
					end
				elseif am == "Angel" then
					for au, av in ipairs({ 1.5, 3, 4.5 }) do
						spray(
							"Wings",
							"WingInnate",
							fxPreset("sparkles_main.dds", 5, 1.8, 0.5, 0.35, 0.8, 180),
							onWing(ar, av, 2),
							0.4
						)
					end
				elseif am == "Demon" then
					for au, av in ipairs({ { 5.4, 3.3 }, { 4.9, 0.9 }, { 3.4, -0.9 }, { 2.9, 3.6 } }) do
						spray(
							"Wings",
							"WingInnate",
							fxPreset("fire_main.dds", 14, 0.55, 0.5, 0.75, 5, 15),
							onWing(ar, av[1], av[2]),
							0
						)
					end
				elseif am == "Cyber" then
					for au, av in ipairs({ { 4.2, 3.4 }, { 4.6, 1.6 }, { 3.6, -0.2 } }) do
						spray(
							"Wings",
							"WingInnate",
							fxPreset("sparkles_main.dds", 10, 0.3, 6, 0.3, 0, 180),
							onWing(ar, av[1], av[2])
						)
					end
				elseif am == "Butterfly" then
					for au, av in ipairs({ { 3, 4 }, { 4.2, 2.6 }, { 2.6, -1.4 } }) do
						spray(
							"Wings",
							"WingInnate",
							fxPreset("sparkles_main.dds", 7, 2, 0.6, 0.28, -0.8, 180),
							onWing(ar, av[1], av[2]),
							0.35
						)
					end
				elseif am == "Crystal" then
					for au, av in ipairs({ { 2.6, 3 }, { 3.4, 1 }, { 2.2, -0.8 } }) do
						spray(
							"Wings",
							"WingInnate",
							fxPreset("sparkles_main.dds", 3, 0.8, 0.2, 0.7, 0, 180),
							onWing(ar, av[1], av[2]),
							0.5
						)
					end
				end
			end
			if am == "Angel" then
				for ar = 1, 14 * ao do
					bit("Wings", "WingInnate", al(0.13, 0.42, 0.03), 0.8, function()
						local as, au = (B * 0.22 + ar * 0.173) % 1, ar % 2 == 0 and 1 or -1
						return Q1_(au * (1 + (ar * 0.71) % 3.6) + Q12_(B * 2 + ar) * 0.4, 2.2 - as * 4.5, 1 + as)
							* Q2_(0, B + ar, Q12_(B * 3 + ar) * 0.9)
					end)
				end
			elseif am == "Blade" or am == "Demon" then
				for ar = 1, 18 * ao do
					bit("Wings", "WingInnate", al(0.07, 0.16, 0.07), (ar % 3) * 0.25, function()
						local as, au = (B * 0.5 + ar * 0.137) % 1, ar % 2 == 0 and 1 or -1
						return Q1_(au * (0.8 + (ar * 0.53) % 4) + Q12_(B * 3 + ar) * 0.25, -0.8 + as * 5, 1.3)
					end)
				end
			elseif am == "Cyber" then
				for ar = 1, 6 do
					local as = ar % 2 == 0 and 1 or -1
					bit("Wings", "WingInnate", al(0.05, 1.1, 0.05), 0.4, function()
						local au = (B * 0.8 + math.ceil(ar / 2) / 3) % 1
						return hingeAt(as) * Q1_(as * (0.8 + au * 3.8), 1.2 + Q12_(au * math.pi) * 0.8, 0.25)
					end)
				end
			elseif am == "Butterfly" then
				for ar = 1, q and 3 or 6 do
					local function pose()
						local as = B * (0.8 + ar * 0.09) + ar * 2.1
						return Q1_(Q13_(as) * (3 + ar % 3), 1.5 + Q12_(as * 2 + ar) * 1.4, 1 + Q12_(as) * 1.6)
							* Q2_(0, -as, 0)
					end
					for as = -1, 1, 2 do
						bit("Wings", "WingInnate", al(0.3, 0.03, 0.24), 0.3, function()
							local au = Q12_(B * 14 + ar) * 0.9
							return pose() * Q2_(0, 0, as * au) * Q1_(as * 0.15, 0, 0)
						end)
					end
				end
			elseif am == "Crystal" then
				for ar = 1, 10 * ao do
					bit("Wings", "WingInnate", al(0.1, 0.34, 0.1), (ar % 3) * 0.3, function()
						local as = B * 0.9 + ar / (10 * ao) * U
						return Q1_(Q13_(as) * 4.2, 1.6 + Q12_(as * 3 + ar) * 0.5, 1 + Q12_(as) * 1.5)
							* Q2_(B * 2 + ar, B, 0.5)
					end)
				end
			end
			local ar, as =
				p.HaloStyle,
				{
					Royal = { h = 0.13, s = 0.75, v = 1 },
					Angel = { h = 0.14, s = 0.25, v = 1 },
					Swords = { h = 0.57, s = 0.6, v = 1 },
					Atom = { h = 0.5, s = 0.8, v = 1 },
					Demon = { h = 0.02, s = 0.95, v = 1 },
					Clock = { h = 0.11, s = 0.6, v = 1 },
				}
			aa.HaloInnate = as[ar] or as.Royal
			local function around(au, av, aw, ax)
				return function()
					local ay = au + B * aw
					return haloTop() * Q1_(Q13_(ay) * av, ax or 0, Q12_(ay) * av)
				end
			end
			local function comet(au, av, aw)
				addTrail(anchor("Halo", around(au, av, aw)), 0.08, 0.45, "HaloInnate")
			end
			local au = q and 3 or 6
			for av = 1, au do
				local aw = av / au * U
				if ar == "Royal" then
					spray(
						"Halo",
						"HaloInnate",
						fxPreset("sparkles_main.dds", 4, 1, 0.3, 0.25, -1.5, 180),
						around(aw, 1.3, 0.5, 0.2)
					)
				elseif ar == "Angel" then
					spray(
						"Halo",
						"HaloInnate",
						fxPreset("sparkles_main.dds", 4, 1.4, 0.3, 0.22, 1.2, 30),
						around(aw, 1.05, 0.3),
						0.5
					)
				elseif ar == "Demon" then
					spray(
						"Halo",
						"HaloInnate",
						fxPreset("fire_main.dds", 12, 0.45, 0.3, 0.55, 4, 10),
						around(aw, 1.1, -0.6, 0.1),
						0
					)
				elseif ar == "Swords" then
					spray(
						"Halo",
						"HaloInnate",
						fxPreset("sparkles_main.dds", 5, 0.5, 0.5, 0.25, -3, 40),
						around(aw, 1.55, 0.7, -0.45)
					)
				elseif ar == "Clock" then
					spray(
						"Halo",
						"HaloInnate",
						fxPreset("sparkles_main.dds", 2, 1.2, 0.2, 0.3, 0.5, 180),
						around(aw, 1.7, 0.4)
					)
				end
			end
			if ar == "Royal" then
				comet(0, 1.55, 3)
				comet(math.pi, 1.55, 3)
			elseif ar == "Angel" then
				comet(0, 1.36, 2)
				local av = anchor("Halo", haloTop)
				local aw = new("PointLight", { Color = tint(0.3, "HaloInnate"), Range = 10, Brightness = 1.5 }, av)
				table.insert(A, { o = aw, tone = 0.3, group = "HaloInnate" })
			elseif ar == "Swords" then
				for av = 1, 4 do
					comet(av / 4 * U, 1.55, 0.7)
				end
			elseif ar == "Atom" then
				for av = 1, 3 do
					local aw = anchor("Halo", function()
						local aw = B * 4 + av * 2
						return haloTop()
							* Q2_(0, av * U / 3 + B * 0.6, 0)
							* Q2_(0.75, 0, 0)
							* Q1_(Q13_(aw) * 1.3, 0, Q12_(aw) * 1.3)
					end)
					addTrail(aw, 0.08, 0.3, "HaloInnate")
				end
			elseif ar == "Clock" then
				comet(0, 1.4, 1)
			end
			if ar == "Demon" or ar == "Angel" or ar == "Royal" then
				for av = 1, 8 * ao do
					bit("Halo", "HaloInnate", al(0.07, 0.07, 0.07), 0.4, function()
						local aw = (B * 0.45 + av * 0.23) % 1
						return haloTop() * Q1_(Q13_(av * 2.4) * 1.1, aw * 1.1, Q12_(av * 2.4) * 1.1)
					end)
				end
			end
		end
		function _()
			local al = ak[p.HaloStyle] or ak.Royal
			al()
			X()
		end
		function ad()
			for al = 1, 2 do
				local am = piece("Orbs", Q0_(0.32, 0.32, 0.32), 0.7, 0, function()
					local am = B * 1.7 + al * math.pi
					return Q1_(Q13_(am) * 2.4, 0.4 + Q12_(am * 2) * 0.7, Q12_(am) * 2.4)
				end)
				addTrail(am, 0.15, 0.6, "Orbs")
			end
		end
		local al = Q0_
		local function hub(am)
			return solid("Part", "Aura", al(0.1, 0.1, 0.1), 0, am, nil, { Transparency = 1 })
		end
		local function att(am, an)
			return new("Attachment", { Position = an or Q9_ }, am)
		end
		local function beam(am, an, ao, ap, aq, ar, as)
			as = as or "Aura"
			local au = new(
				"Beam",
				{
					Attachment0 = an,
					Attachment1 = ao,
					Width0 = ap,
					Width1 = ap,
					FaceCamera = true,
					LightEmission = 1,
					LightInfluence = 0,
					Brightness = 2.5,
					Segments = q and 8 or 14,
					Color = Q8_(tint(aq, as)),
					Transparency = type(ar) == "number" and Q7_(ar) or ar,
				},
				am
			)
			table.insert(A, { o = au, tone = aq, group = as, fx = true })
			return au
		end
		local function line(am, an, ao, ap, aq, ar)
			return beam(am, att(am, an), att(am, ao), ap, aq, ar)
		end
		local function circle(am, an, ao, ap, aq, ar)
			local as, au = {}, {}
			for av = 1, 4 do
				as[av] = att(am)
			end
			for av = 1, 4 do
				au[av] = beam(am, as[av], as[av % 4 + 1], ao, ap, aq)
			end
			local function resize(av, aw)
				for ax, ay in ipairs(as) do
					local az = ax * U / 4
					ay.CFrame = CFrame.fromMatrix(
						al(Q13_(az) * av, aw or ar or 0, Q12_(az) * av),
						al(-Q12_(az), 0, Q13_(az)),
						Vector3.yAxis
					)
				end
				for ax, ay in ipairs(au) do
					ay.CurveSize0, ay.CurveSize1 = av * 0.5523, av * 0.5523
				end
			end
			resize(an)
			return resize, au
		end
		local function spin(am, an, ao)
			return function()
				return am() * Q1_(0, ao or 0, 0) * Q2_(0, B * an, 0)
			end
		end
		local function polar(am, an, ao)
			return al(Q13_(am) * an, ao or 0, Q12_(am) * an)
		end
		local function pillars(am, an, ao, ap, aq, ar)
			local as, au = hub(spin(am, ar)), Q7_(0.45, 1)
			for av = 1, an do
				local aw, ax = av / an * U, av % 2 == 0 and ap or ap * 0.6
				line(as, polar(aw, ao), polar(aw, ao * 0.85, ax), aq, 0.25, au)
			end
		end
		local function wave(am, an, ao, ap, aq, ar, as)
			local au, av, aw, ax = nil, nil, nil, -1
			aw = hub(function()
				local ay = (B * ao + an) % 1
				if B - ax >= 1 / 30 or B < ax then
					ax = B
					local az = 1 - (1 - ay) * (1 - ay)
					au(ap + (aq - ap) * az, (as or 0) * az)
					local aA = Q7_(0.05 + ay * 0.95)
					for aB, aC in ipairs(av) do
						aC.Transparency = aA
						aC.Width0, aC.Width1 = ar * (1 - ay * 0.6), ar * (1 - ay * 0.6)
					end
				end
				return am()
			end)
			au, av = circle(aw, ap, ar, 0.3, 0.2)
		end
		local function comet(am, an, ao, ap)
			local aq = solid("Part", "Aura", al(ao, ao, ao), 0.6, function()
				return am() * an()
			end, nil, { Shape = Enum.PartType.Ball, Material = Enum.Material.Neon })
			if not q or ao > 0.2 then
				addTrail(aq, ao * 0.8, ap, "Aura")
			end
		end
		local function mist(am, an)
			return emitter(am, 0.35, an, "AuraFx")
		end
		local function disc(am, an)
			return solid("Part", "Aura", al(an, 0.1, an), 0, am, nil, { Transparency = 1 })
		end
		local am = {}
		function am.Nova(an)
			local ao = hub(spin(an, 0.35))
			circle(ao, 4.1, 0.09, 0, 0)
			circle(ao, 3.7, 0.04, 0.6, 0.15)
			for ap = 1, 24 do
				local aq = ap / 24 * U
				line(ao, polar(aq, 3.72), polar(aq + (ap % 2 == 0 and 0.05 or 0), 4.07), 0.05, 0.5, 0.1)
			end
			local ap = hub(spin(an, -0.55, 0.02))
			circle(ap, 2.9, 0.06, 0.15, 0.05)
			for aq = 0, 5 do
				line(ap, polar(aq * U / 6, 2.9), polar((aq + 2) * U / 6, 2.9), 0.07, 0.35, 0.1)
			end
			local aq = hub(spin(an, 1.1, 0.04))
			circle(aq, 1.45, 0.07, 0.5, 0.05)
			for ar = 0, 3 do
				line(aq, polar(ar * U / 4, 1.45), polar((ar + 1) * U / 4, 1.45), 0.04, 0.7, 0.15)
			end
			pillars(an, q and 6 or 12, 3.7, 4.5, 0.5, 0.25)
			wave(an, 0, 0.45, 1.5, 6, 0.35)
			wave(an, 0.5, 0.45, 1.5, 6, 0.2)
			local ar = hub(spin(an, 0.8, 4.8))
			circle(ar, 1.7, 0.08, 0.4, 0.1)
			for as = 1, 2 do
				for au = 0, q and 0 or 1 do
					comet(an, function()
						local av, aw = (B * 0.28 + au * 0.5) % 1, B * 2.6 + as * math.pi + au * 1.6
						return Q1_(polar(aw, 2.7 - av, 0.2 + Q12_(av * math.pi / 2) * 4.6))
					end, 0.24, 0.7)
				end
			end
			local as = disc(an, 5)
			mist(
				as,
				{ Rate = 36, Lifetime = Q10_(1, 2), Speed = Q10_(2, 4.5), Size = Q7_(0.3, 0), LockedToPart = false }
			)
			mist(
				as,
				{ Rate = 6, Lifetime = Q10_(1, 1.6), Speed = Q10_(3, 5), Size = Q7_(0.9, 0), Transparency = Q7_(0.5, 1) }
			)
		end
		function am.Pulse(an)
			local ao = hub(spin(an, 0.6))
			circle(ao, 1.7, 0.12, 0.2, 0)
			circle(ao, 2.05, 0.04, 0.7, 0.2)
			for ap = 1, 8 do
				local aq = ap / 8 * U
				line(ao, polar(aq, 2.15), polar(aq, 2.7), 0.1, 0.4, Q7_(0, 1))
			end
			for ap = 0, 3 do
				wave(an, ap / 4, 0.55, 1.2, 6.5, 0.4)
			end
			for ap = 0, 2 do
				wave(an, ap / 3, 0.4, 3, 1.2, 0.14, 5)
			end
			pillars(an, 6, 1.7, 5, 0.7, -0.3)
			for ap = 1, 3 do
				comet(an, function()
					local aq = B * 2.2 + ap * U / 3
					return Q1_(polar(aq, 3, 0.5 + Q12_(B * 3 + ap * 2) * 0.4))
				end, 0.3, 0.55)
			end
			mist(disc(an, 3), { Rate = 20, Lifetime = Q10_(1, 1.8), Speed = Q10_(3, 6), Size = Q7_(0.35, 0) })
		end
		function am.Spark(an)
			local ao = hub(spin(an, 1.4))
			circle(ao, 3, 0.1, 0, 0)
			local ap = hub(spin(an, -2))
			circle(ap, 2.55, 0.04, 0.65, 0.1)
			for aq = 1, 8 do
				local ar = aq / 8 * U
				line(ap, polar(ar, 2.55), polar(ar + 0.25, 3), 0.05, 0.5, 0.1)
			end
			local aq = Random.new()
			for ar = 1, q and 4 or 7 do
				local as, au, av, aw = {}, {}, -1, nil
				aw = hub(function()
					local ax = math.floor(B * 11 + ar * 0.37)
					if ax ~= av then
						av = ax
						local ay, az, aA = aq:NextNumber() < 0.65, aq:NextNumber(0, U), aq:NextNumber(2, 5)
						for aB = 0, 4 do
							local aC = aB == 0 and 0 or 0.55
							as[aB].Position = polar(az, 3 - aB * 0.3, aA * aB / 4)
								+ al(aq:NextNumber(-aC, aC), aq:NextNumber(-aC, aC) * 0.5, aq:NextNumber(-aC, aC))
						end
						local aB = Q7_(ay and 0 or 1)
						for aC, aD in ipairs(au) do
							aD.Transparency = aB
						end
					end
					return an()
				end)
				for ax = 0, 4 do
					as[ax] = att(aw)
				end
				for ax = 1, 4 do
					au[ax] = beam(aw, as[ax - 1], as[ax], 0.2 - ax * 0.03, 0.55, 0)
					au[ax].Segments = 1
				end
			end
			wave(an, 0, 0.9, 1, 5, 0.2)
			for ar = 1, 2 do
				comet(an, function()
					local as = B * 5 + ar * math.pi
					return Q1_(polar(as, 2.2, 2.2 + Q12_(B * 2 + ar * math.pi) * 1.8))
				end, 0.22, 0.35)
			end
			mist(
				disc(an, 5),
				{
					Rate = 45,
					Lifetime = Q10_(0.3, 0.8),
					Speed = Q10_(6, 12),
					Size = Q7_(0.25, 0),
					Orientation = Enum.ParticleOrientation.VelocityParallel,
					Squash = Q7_(1.5),
					SpreadAngle = Q6_(35, 35),
				}
			)
		end
		function am.Wisp(an)
			for ao = 0, 2 do
				local ap = hub(spin(an, 0.7, 0.03 + ao * 0.01))
				local aq = att(ap, polar(ao * U / 3, 0.5))
				for ar = 1, 6 do
					local as = att(ap, polar(ao * U / 3 + ar * 0.42, 0.5 + ar * 0.55))
					beam(ap, aq, as, 0.34 - ar * 0.045, 0.3, 0.1 + ar * 0.11)
					aq = as
				end
			end
			local ao = hub(spin(an, -0.25))
			circle(ao, 3.8, 0.05, 0.5, 0.35)
			for ap = 1, q and 4 or 6 do
				comet(an, function()
					local aq, ar = (B * 0.17 + ap / 6) % 1, B * 1.3 + ap * U / 6
					local as = 2.8 - Q12_(aq * math.pi) * 0.8
					return Q1_(polar(ar, as, 0.3 + aq * 5 + Q12_(B * 3 + ap) * 0.2))
				end, 0.26, 1.1)
			end
			local ap = disc(an, 5)
			mist(
				ap,
				{
					Rate = 10,
					Lifetime = Q10_(2, 3),
					Speed = Q10_(0.3, 1),
					Size = Q7_(1.2, 2.8),
					Texture = "rbxasset://textures/particles/smoke_main.dds",
					Transparency = Q7_(0.7, 1),
					RotSpeed = Q10_(-30, 30),
					Rotation = Q10_(0, 360),
				}
			)
			mist(
				ap,
				{ Rate = 14, Lifetime = Q10_(2, 3.5), Speed = Q10_(0.8, 2), Size = Q7_(0.22, 0), SpreadAngle = Q6_(
					25,
					25
				) }
			)
		end
		local an = { Nova = { h = 0.57, s = 0.65, v = 1 }, Pulse = { h = 0.78, s = 0.6, v = 1 }, Spark = {
			h = 0.13,
			s = 0.8,
			v = 1,
		}, Wisp = {
			h = 0.45,
			s = 0.6,
			v = 1,
		} }
		function ae()
			local ao = p.Aura
			if not am[ao] then
				return
			end
			aa.Aura = an[ao]
			local function floor()
				return Q1_(0, t + 0.08, 0)
			end
			am[ao](floor)
			local ap = new("PointLight", { Color = tint(0, "Aura"), Range = 14, Brightness = 1.5 }, disc(floor, 1))
			table.insert(A, { o = ap, tone = 0, group = "Aura" })
		end
	end
	local af, ag = {}, nil
	local function body(ah, ai, aj)
		return ah:FindFirstChild(ai) or ah:FindFirstChild(aj) or ah:FindFirstChild("HumanoidRootPart")
	end
	local function hide(ah, ai)
		if ai then
			if af[ah] == nil then
				af[ah] = ah.Transparency
			end
			ah.Transparency = 1
		elseif af[ah] ~= nil then
			ah.Transparency = af[ah]
			af[ah] = nil
		end
	end
	local function avatar(ah)
		local ai = ah:FindFirstChild("Head")
		if ai then
			hide(ai, o.Headless)
			for aj, ak in ipairs(ai:GetChildren()) do
				if ak:IsA("Decal") then
					hide(ak, o.Headless)
				end
			end
		end
		for aj, ak in ipairs({ "Right Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
			local al = ah:FindFirstChild(ak)
			if al then
				hide(al, o.Korblox)
			end
		end
		local aj = ah:FindFirstChild("RightUpperLeg") or ah:FindFirstChild("Right Leg")
		if o.Korblox and aj then
			local ak = ah:FindFirstChild("LowerTorso") or ah:FindFirstChild("Torso")
			if not ak then
				return
			end
			local al = ag and ag.Parent and ag:FindFirstChild("LegWeld")
			if not al or al.Part0 ~= ak then
				if ag then
					ag:Destroy()
				end
				ag = new(
					"Part",
					{
						Size = Q0_(1, 1, 1),
						Anchored = false,
						Massless = true,
						CanCollide = false,
						CanTouch = false,
						CanQuery = false,
						CastShadow = false,
						Color = T,
						CFrame = aj.CFrame,
					},
					nil
				)
				new(
					"SpecialMesh",
					{
						MeshType = Enum.MeshType.FileMesh,
						MeshId = "rbxassetid://902942096",
						TextureId = "rbxassetid://902843398",
					},
					ag
				)
				al = new("Weld", { Name = "LegWeld", Part0 = ak, Part1 = ag }, ag)
				ag.Parent = r
			end
			local am = aj.Name == "Right Leg"
			local an, ao, ap =
				am and ak:FindFirstChild("Right Hip") or aj:FindFirstChild("RightHip"),
				Q0_(ak.Size.X / 4, -ak.Size.Y / 2, 0),
				Q0_(0, aj.Size.Y / 2, 0)
			if an and an:IsA("Motor6D") then
				ao, ap = an.C0.Position, an.C1.Position
			end
			local aq = ak.CFrame:ToObjectSpace(aj.CFrame).Rotation
			al.C0 = Q1_(ao) * aq * Q1_(-ap) * Q1_(0, (am and 0.15 or -0.1) + F, 0)
		elseif ag then
			ag:Destroy()
			ag = nil
		end
	end
	local ah, ai, aj
	do
		local function addFire(ak, al)
			local am = new("Attachment", { Position = Q0_(al, 0.5, 0) }, ak)
			new(
				"ParticleEmitter",
				{
					Texture = "rbxasset://textures/particles/fire_main.dds",
					Color = Q8_(Q3_(255, 190, 40), Q3_(220, 30, 0)),
					LightEmission = 1,
					Rate = q and 14 or 28,
					Lifetime = Q10_(0.35, 0.7),
					Speed = Q10_(0.5, 1.5),
					Acceleration = Q0_(0, 4, 0),
					Size = Q7_(0.55, 0),
					Transparency = Q7_(0.1, 1),
				},
				am
			)
		end
		local function addGlitter(ak)
			new(
				"ParticleEmitter",
				{
					Texture = VPXSPK,
					Color = Q8_(Q3_(255, 220, 60)),
					LightEmission = 1,
					Rate = 8,
					Lifetime = Q10_(0.6, 1.2),
					Speed = Q10_(0.3, 1),
					SpreadAngle = Q6_(180, 180),
					Size = Q7_(0.3, 0),
					LockedToPart = true,
				},
				ak
			)
		end
		local function hornFallback(ak, al)
			for am = -1, 1, 2 do
				local an = { Q0_(0.45, 0.35, 0), Q0_(0.9, 0.6, 0), Q0_(1.15, 1.05, -0.05), Q0_(1.1, 1.55, -0.2) }
				for ao = 1, 3 do
					local ap, aq, ar = an[ao] * Q0_(am, 1, 1), an[ao + 1] * Q0_(am, 1, 1), 0.38 - ao * 0.08
					local as = new(
						"Part",
						{
							Size = Q0_(ar, ar, (aq - ap).Magnitude * 1.35),
							Anchored = true,
							CanCollide = false,
							CanTouch = false,
							CanQuery = false,
							CastShadow = false,
							Color = Q3_(60 + ao * 60, 10 + ao * 15, 5),
							Material = Enum.Material.Neon,
						},
						al
					)
					new("SpecialMesh", { MeshType = Enum.MeshType.Sphere }, as)
					local au = Q11_((ap + aq) / 2, aq)
					table.insert(ak.parts, {
						p = as,
						offset = function()
							return au
						end,
					})
					if ao == 3 then
						addFire(as, 0)
					end
				end
			end
		end
		local function buildHat(ak, al, am, an, ao)
			if not o[ak] then
				return
			end
			local ap = r
			task.spawn(function()
				if not K[al] then
					local aq, ar = pcall(function()
						return game:GetObjects("rbxassetid://" .. al)[1]
					end)
					if aq then
						K[al] = ar
					end
				end
				if r ~= ap or not ap then
					return
				end
				local aq = K[al] and K[al]:Clone()
				local ar, as = aq and aq:FindFirstChild("Handle"), { parts = {}, fx = {}, key = ak, height = am }
				if ar then
					for au, av in ipairs(aq:GetDescendants()) do
						if av:IsA("LuaSourceContainer") then
							av:Destroy()
						end
					end
					ar.Anchored, ar.CanCollide, ar.CanTouch, ar.CanQuery = true, false, false, false
					ar.Massless = true
					local au, av =
						ar:FindFirstChildOfClass("Attachment"), aq:IsA("Accoutrement") and aq.AttachmentPoint or Q1_()
					as.parts[1] = {
						p = ar,
						offset = function(aw)
							local ax = au and aw:FindFirstChild(au.Name)
							if ax then
								return ax.CFrame * au.CFrame:Inverse()
							end
							return Q1_(0, 0.5, 0) * av:Inverse()
						end,
					}
					ar.Parent = ap
					if
						not (
							ar:FindFirstChildWhichIsA("Fire", true)
							or ar:FindFirstChildWhichIsA("ParticleEmitter", true)
							or ar:FindFirstChildWhichIsA("Sparkles", true)
						)
					then
						an(ar)
					end
				else
					ao(as, ap)
				end
				for au, av in ipairs(as.parts) do
					for aw, ax in ipairs(av.p:GetDescendants()) do
						if ax:IsA("Fire") or ax:IsA("Sparkles") or ax:IsA("ParticleEmitter") or ax:IsA("Light") then
							table.insert(as.fx, ax)
						end
					end
				end
				J[ak] = as
			end)
		end
		local function buildHats()
			buildHat("Horns", 215718515, function()
				return H
			end, function(ak)
				addFire(ak, -ak.Size.X * 0.4)
				addFire(ak, ak.Size.X * 0.4)
			end, hornFallback)
			buildHat(
				"RoyalCrown",
				10159600649,
				function()
					return I
				end,
				addGlitter,
				function()
					W = "RoyalCrown"
					X()
					W = "Crown"
				end
			)
		end
		local function pin(part, base, offset)
			local w = part:FindFirstChild("VPXPin")
			if not w then
				w = new("Weld", { Name = "VPXPin" }, part)
			end
			w.C0 = offset
			if w.Part0 ~= base then
				w.Part0, w.Part1 = base, part
			end
			if part.Anchored then
				part.Massless, part.CanCollide, part.Anchored = true, false, false
			end
		end
		local function updateHats(ak, al)
			for am, an in pairs(J) do
				for ao, ap in ipairs(an.parts) do
					ap.p.LocalTransparencyModifier = al and 1 or 0
					pin(ap.p, ak, Q1_(0, an.height(), 0) * ap.offset(ak))
				end
				for ao, ap in ipairs(an.fx) do
					ap.Enabled = not al
				end
			end
		end
		do
			-- apply the avatar visuals to copies of my character (previews, inventory, MVP screens)
			local found = setmetatable({}, { __mode = "k" })
			local function add(x)
				local model = x.Parent
				if x.Name == "Head" and x:IsA("BasePart") and model and model:IsA("Model") then
					found[model] = found[model] or {}
				end
			end
			local function mine(model)
				local me = j.Character
				if model == me or (r and model:IsDescendantOf(r)) or game:GetService("Players"):GetPlayerFromCharacter(model) then
					return false
				end
				if model.Name == j.Name or model.Name == j.DisplayName then
					return true
				end
				local same = false
				for _, pair in ipairs({ { "Shirt", "ShirtTemplate" }, { "Pants", "PantsTemplate" } }) do
					local a, b = me and me:FindFirstChildOfClass(pair[1]), model:FindFirstChildOfClass(pair[1])
					if a or b then
						if not (a and b and a[pair[2]] == b[pair[2]]) then
							return false
						end
						same = true
					end
				end
				return same
			end
			local function undo(state)
				for part, old in pairs(state.hidden or {}) do
					part.Transparency = old
				end
				for _, item in ipairs(state.added or {}) do
					item.p:Destroy()
				end
				state.hidden, state.added, state.sig = {}, {}, nil
			end
			local function fade(state, part)
				if part then
					if state.hidden[part] == nil then
						state.hidden[part] = part.Transparency
					end
					part.Transparency = 1
				end
			end
			local function copyPart(state, model, source, base, rel, alpha)
				local p = source:Clone()
				if not p then
					return
				end
				for _, d in ipairs(p:GetDescendants()) do
					if d:IsA("JointInstance") or d:IsA("WeldConstraint") then
						d:Destroy()
					end
				end
				p.Anchored, p.Transparency, p.LocalTransparencyModifier = true, alpha, 0
				p.CFrame = base.CFrame * rel
				p.Parent = model
				table.insert(state.added, { p = p, base = base, rel = rel })
			end
			local function apply(model, state)
				local me = j.Character
				local head, liveHead = model:FindFirstChild("Head"), me and me:FindFirstChild("Head")
				if not head or not liveHead then
					return
				end
				local leg = model:FindFirstChild("Right Leg") or model:FindFirstChild("RightUpperLeg")
				local worn = {}
				for _, e in ipairs(z) do
					if (e.group == "Crown" or e.group == "RoyalCrown" or e.group == "Halo") and ah(e.group) and e.alpha < 1 then
						table.insert(worn, { e.p, e.alpha })
					end
				end
				for _, hat in pairs(J) do
					for _, part in ipairs(hat.parts) do
						table.insert(worn, { part.p, part.p.Transparency })
					end
				end
				local sig = table.concat({ tostring(o.Headless), tostring(o.Korblox), tostring(leg ~= nil), tostring(ag ~= nil), #worn, F }, "/")
				if state.sig == sig then
					return
				end
				undo(state)
				state.sig = sig
				if o.Headless then
					fade(state, head)
					for _, d in ipairs(head:GetChildren()) do
						if d:IsA("Decal") then
							fade(state, d)
						end
					end
				end
				if o.Korblox and leg and ag then
					for _, name in ipairs({ "Right Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
						fade(state, model:FindFirstChild(name))
					end
					local y = (leg.Name == "Right Leg" and 0.15 or -0.1) + F
					copyPart(state, model, ag, leg, Q1_(0, y, 0), 0)
				end
				for _, item in ipairs(worn) do
					copyPart(state, model, item[1], head, liveHead.CFrame:ToObjectSpace(item[1].CFrame), item[2])
				end
			end
			-- cover my avatar pictures with a local 3D copy (only visible on this device)
			local images = setmetatable({}, { __mode = "k" })
			local function addImage(x)
				if x:IsA("ImageLabel") or x:IsA("ImageButton") then
					images[x] = images[x] or {}
				end
			end
			local function pictureKind(image)
				local url = image.Image:lower() .. "&"
				local uid = tostring(j.UserId)
				if not (url:find("[?&/]id=" .. uid .. "&") or url:find("userid=" .. uid .. "&")) then
					return nil
				end
				if url:find("headshot") then
					return "head"
				elseif url:find("bust") then
					return "bust"
				elseif url:find("avatar") then
					return "full"
				end
			end
			local function uncover(image, state)
				if state.view then
					state.view:Destroy()
					image.ImageTransparency = state.old
					state.view, state.sig = nil, nil
				end
			end
			local function cover(image, state, kind)
				local me = j.Character
				if not me or not me:FindFirstChild("Head") or not me:FindFirstChild("HumanoidRootPart") then
					return
				end
				local sig = table.concat({ kind, tostring(me), tostring(o.Headless), tostring(o.Korblox), tostring(o.Crown), tostring(o.RoyalCrown), tostring(o.Horns), tostring(o.Halo) }, "/")
				if state.sig == sig and state.view and state.view.Parent then
					return
				end
				uncover(image, state)
				local was = me.Archivable
				me.Archivable = true
				local copy = me:Clone()
				me.Archivable = was
				for _, d in ipairs(copy:GetDescendants()) do
					if d:IsA("LuaSourceContainer") then
						d:Destroy()
					elseif d:IsA("BasePart") then
						d.Anchored, d.LocalTransparencyModifier = true, 0
					end
				end
				copy.Name = j.Name
				local view = new("ViewportFrame", {
					Name = "VPXThumb",
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					ZIndex = image.ZIndex,
					Ambient = Color3.fromRGB(200, 200, 200),
					LightColor = Color3.new(1, 1, 1),
				})
				local corner = image:FindFirstChildOfClass("UICorner")
				if corner then
					corner:Clone().Parent = view
				end
				local world = new("WorldModel", {}, view)
				local root, head = copy.HumanoidRootPart, copy.Head
				local target = kind == "head" and head.Position
					or kind == "bust" and head.Position - Vector3.new(0, 0.8, 0)
					or root.Position
				local distance = kind == "head" and 5 or kind == "bust" and 8 or 15
				view.CurrentCamera = new("Camera", {
					FieldOfView = 30,
					CFrame = CFrame.lookAt(target + root.CFrame.LookVector * distance, target),
				}, view)
				view.Parent = image
				copy.Parent = world
				state.view, state.sig, state.old = view, sig, image.ImageTransparency
				image.ImageTransparency = 1
			end
			-- streamer mode: hide every player's name, id and picture on this screen
			local Players = game:GetService("Players")
			local StarterGui = game:GetService("StarterGui")
			local known, ids, names = {}, {}, {}
			local texts, pictures, humanoids = setmetatable({}, { __mode = "k" }), {}, {}
			local core = nil
			local function remember(player)
				for _, name in ipairs({ player.Name, player.DisplayName, tostring(player.UserId) }) do
					if utf8.len(name) and utf8.len(name) >= 3 then
						local key = name:lower()
						if not known[key] then
							known[key] = true
							table.insert(names, key)
							table.sort(names, function(a, b)
								return #a > #b
							end)
						end
					end
				end
				ids[tostring(player.UserId)] = true
			end
			for _, player in ipairs(Players:GetPlayers()) do
				remember(player)
			end
			hook(Players.PlayerAdded, remember)
			local function censor(text)
				local lower = text:lower()
				for _, name in ipairs(names) do
					local from = 1
					while true do
						local a, b = lower:find(name, from, true)
						if not a then
							break
						end
						text = text:sub(1, a - 1) .. "***" .. text:sub(b + 1)
						lower = text:lower()
						from = a + 3
					end
				end
				return text
			end
			local function hideText(x, state)
				if not o.Streamer or (x:IsA("TextBox") and x:IsFocused()) then
					return
				end
				local text = x.Text
				if text == state.shown then
					return
				end
				local clean = censor(text)
				if clean == text and x.RichText then
					-- a name split up by formatting tags
					local plain = x.ContentText
					local hidden = censor(plain)
					if hidden ~= plain then
						clean = hidden:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
					end
				end
				if clean ~= text then
					state.real, state.shown = text, clean
					x.Text = clean
				end
			end
			local function hidePicture(image)
				if not o.Streamer then
					return
				end
				local url = image.Image:lower() .. "&"
				local id = url:match("[?&/]id=(%d+)&") or url:match("userid=(%d+)&")
				if
					id
					and ids[id]
					and (url:find("avatar") or url:find("headshot") or url:find("bust"))
					and image.ImageTransparency < 1
				then
					pictures[image] = image.ImageTransparency
					image.ImageTransparency = 1
				end
			end
			local function hideTag(humanoid)
				if o.Streamer and Players:GetPlayerFromCharacter(humanoid.Parent) then
					humanoids[humanoid] = humanoids[humanoid] or humanoid.DisplayDistanceType
					humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				end
			end
			local function addText(x)
				if x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox") then
					if not texts[x] then
						local state = {}
						texts[x] = state
						local function now()
							pcall(hideText, x, state)
						end
						hook(x:GetPropertyChangedSignal("Text"), now)
						now()
					end
				elseif x:IsA("ImageLabel") or x:IsA("ImageButton") then
					local function now()
						pcall(hidePicture, x)
					end
					hook(x:GetPropertyChangedSignal("Image"), now)
					now()
				elseif x:IsA("Humanoid") then
					pcall(hideTag, x)
				end
			end
			local function stream()
				if not core then
					core = {}
					for _, kind in ipairs({ Enum.CoreGuiType.PlayerList }) do
						pcall(function()
							core[kind] = StarterGui:GetCoreGuiEnabled(kind)
						end)
					end
				end
				for kind in pairs(core) do
					pcall(StarterGui.SetCoreGuiEnabled, StarterGui, kind, false)
				end
				for _, player in ipairs(Players:GetPlayers()) do
					local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
					if humanoid then
						hideTag(humanoid)
					end
				end
				for x, state in pairs(texts) do
					pcall(hideText, x, state)
				end
				for image in pairs(images) do
					pcall(hidePicture, image)
				end
			end
			local function unstream()
				if not core then
					return
				end
				for kind, was in pairs(core) do
					pcall(StarterGui.SetCoreGuiEnabled, StarterGui, kind, was)
				end
				for humanoid, was in pairs(humanoids) do
					pcall(function()
						humanoid.DisplayDistanceType = was
					end)
				end
				for x, state in pairs(texts) do
					pcall(function()
						if state.shown and x.Text == state.shown then
							x.Text = state.real
						end
						state.shown, state.real = nil, nil
					end)
				end
				for image, was in pairs(pictures) do
					pcall(function()
						image.ImageTransparency = was
					end)
				end
				core, pictures, humanoids = nil, {}, {}
			end
			local tick, watchTexts = 0, nil
			hook(f.Heartbeat, function(dt)
				tick += dt
				if tick < 0.5 then
					return
				end
				tick = 0
				if o.Streamer then
					if watchTexts then
						watchTexts()
					end
					stream()
				else
					unstream()
				end
			end)
			-- custom field of view, applied after the game's own camera code
			local fovCamera, fovBefore
			local function restoreFov()
				if fovCamera then
					fovCamera.FieldOfView = fovBefore
					fovCamera = nil
				end
			end
			f:BindToRenderStep("VisualProXFov", Enum.RenderPriority.Last.Value + 2, function()
				local camera = workspace.CurrentCamera
				if not o.FovOn or not camera then
					restoreFov()
					return
				end
				if camera ~= fovCamera then
					restoreFov()
					fovCamera, fovBefore = camera, camera.FieldOfView
				end
				camera.FieldOfView = math.clamp(o.FOV, 70, 120)
			end)
			-- skin changer: restyles my own rig, so every game animation keeps working
			local shownChar, shownKey, saved, added = nil, "", {}, {}
			local looks = {
				gold = { Color3.fromRGB(255, 200, 60), Enum.Material.Metal },
				shadow = { Color3.fromRGB(15, 15, 20), Enum.Material.SmoothPlastic },
				neon = { Color3.fromRGB(0, 230, 255), Enum.Material.Neon },
				ice = { Color3.fromRGB(175, 225, 255), Enum.Material.Ice },
				roblox = 1,
				builderman = 156,
				shedletsky = 261,
			}
			local function keep(x, property, value)
				table.insert(saved, { x, property, x[property] })
				x[property] = value
			end
			local function restoreSkin()
				for _, x in ipairs(added) do
					x:Destroy()
				end
				for i = #saved, 1, -1 do
					pcall(function()
						saved[i][1][saved[i][2]] = saved[i][3]
					end)
				end
				saved, added = {}, {}
			end
			local function put(x, parent)
				x.Parent = parent
				table.insert(added, x)
			end
			local function stripClothes(char)
				for _, x in ipairs(char:GetChildren()) do
					if x:IsA("Shirt") or x:IsA("Pants") or x:IsA("ShirtGraphic") then
						keep(x, "Parent", nil)
					elseif x:IsA("Accessory") then
						for _, part in ipairs(x:GetDescendants()) do
							if part:IsA("BasePart") then
								keep(part, "Transparency", 1)
							end
						end
					end
				end
			end
			local function wear(char, accessory)
				local handle = accessory:FindFirstChild("Handle")
				if not handle then
					return
				end
				local mount = handle:FindFirstChildOfClass("Attachment")
				local target
				for _, part in ipairs(char:GetChildren()) do
					if mount and part:IsA("BasePart") and part:FindFirstChild(mount.Name) then
						target = part
						break
					end
				end
				local part = handle:Clone()
				for _, x in ipairs(part:GetDescendants()) do
					if x:IsA("JointInstance") or x:IsA("WeldConstraint") then
						x:Destroy()
					end
				end
				local base = target or char:FindFirstChild("Head")
				if not base then
					return
				end
				part.Anchored, part.Massless, part.CanCollide = false, true, false
				new("Weld", {
					Part0 = base,
					Part1 = part,
					C0 = target and target[mount.Name].CFrame or CFrame.new(),
					C1 = target and mount.CFrame or CFrame.new(),
				}, part)
				put(part, char)
			end
			local function copyUser(char, id, stillWanted)
				local humanoid = char:FindFirstChildOfClass("Humanoid")
				local ok, source = pcall(function()
					return game:GetService("Players"):CreateHumanoidModelFromUserId(id)
				end)
				if not ok or not source then
					warn("VisualProX: โหลดสกินไม่ได้ " .. tostring(source))
					return
				end
				if humanoid and stillWanted() then
					stripClothes(char)
					local colors = source:FindFirstChildOfClass("BodyColors")
					for _, part in ipairs(char:GetChildren()) do
						if colors and part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
							local n = part.Name
							local group = n == "Head" and "Head"
								or n:find("Left") and (n:find("Leg") or n:find("Foot")) and "LeftLeg"
								or n:find("Right") and (n:find("Leg") or n:find("Foot")) and "RightLeg"
								or n:find("Left") and "LeftArm"
								or n:find("Right") and "RightArm"
								or "Torso"
							keep(part, "Color", colors[group .. "Color3"])
						end
					end
					for _, x in ipairs(source:GetChildren()) do
						if x:IsA("Shirt") or x:IsA("Pants") or x:IsA("ShirtGraphic") then
							put(x:Clone(), char)
						elseif x:IsA("Accessory") then
							wear(char, x)
						end
					end
				end
				source:Destroy()
			end
			-- original blocky character built from parts, welded to each limb
			local function block(char, base, size, offset, color, material)
				local part = new("Part", {
					Size = size,
					Color = color,
					Material = material or Enum.Material.Metal,
					CanCollide = false,
					CanQuery = false,
					CanTouch = false,
					Massless = true,
				})
				part.CFrame = base.CFrame * offset
				new("Weld", { Part0 = base, Part1 = part, C0 = offset }, part)
				put(part, char)
			end
			local function knight(char)
				local armor, trim = Color3.fromRGB(35, 40, 55), Color3.fromRGB(150, 160, 180)
				local glow = Color3.fromRGB(0, 230, 255)
				stripClothes(char)
				for _, base in ipairs(char:GetChildren()) do
					if base:IsA("BasePart") and base.Name ~= "HumanoidRootPart" then
						local n, v = base.Name, base.Size
						keep(base, "Transparency", 1)
						for _, d in ipairs(base:GetChildren()) do
							if d:IsA("Decal") then
								keep(d, "Transparency", 1)
							end
						end
						if n == "Head" then
							local w = v.Y * 1.15
							block(char, base, Vector3.new(w, w, w), CFrame.new(), armor)
							block(char, base, Vector3.new(w * 0.85, w * 0.2, 0.08), CFrame.new(0, 0.08, -w / 2), glow, Enum.Material.Neon)
							for side = -1, 1, 2 do
								block(char, base, Vector3.new(0.12, w * 0.7, 0.2), CFrame.new(side * w * 0.55, w * 0.45, 0) * CFrame.Angles(0, 0, -side * 0.35), trim)
							end
						else
							block(char, base, v * 1.04, CFrame.new(), armor)
							if n == "Torso" or n == "UpperTorso" then
								block(char, base, Vector3.new(0.5, 0.5, 0.12), CFrame.new(0, v.Y * 0.1, -v.Z / 2 - 0.06) * CFrame.Angles(0, 0, math.pi / 4), glow, Enum.Material.Neon)
								for side = -1, 1, 2 do
									block(char, base, Vector3.new(0.75, 0.35, v.Z * 1.3), CFrame.new(side * v.X * 0.62, v.Y / 2, 0) * CFrame.Angles(0, 0, -side * 0.25), trim)
									block(char, base, Vector3.new(0.4, v.Y * 0.7, 0.35), CFrame.new(side * 0.4, 0, v.Z / 2 + 0.18), trim)
								end
							else
								block(char, base, Vector3.new(v.X * 1.1, 0.14, v.Z * 1.1), CFrame.new(0, -v.Y * 0.28, 0), glow, Enum.Material.Neon)
							end
						end
					end
				end
			end
			hook(f.Heartbeat, function()
				local char, key = j.Character, o.Look or ""
				if char == shownChar and key == shownKey then
					return
				end
				if char and key ~= "" and not (char:FindFirstChild("Head") and char:FindFirstChildOfClass("Humanoid")) then
					return
				end
				restoreSkin()
				shownChar, shownKey = char, key
				local look = key == "knight" and knight or looks[key]
				if not char or not look then
					return
				end
				task.spawn(function()
					-- give a freshly spawned character time to receive its clothes
					task.wait(1)
					local function stillWanted()
						return shownChar == char and shownKey == key and o.Look == key
					end
					if not stillWanted() then
						return
					end
					if type(look) == "function" then
						look(char)
					elseif type(look) == "number" then
						copyUser(char, look, stillWanted)
					else
						stripClothes(char)
						for _, part in ipairs(char:GetChildren()) do
							if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
								keep(part, "Color", look[1])
								keep(part, "Material", look[2])
								if part:IsA("MeshPart") then
									keep(part, "TextureID", "")
								end
							end
						end
					end
				end)
			end)
			local roots = { workspace, j:WaitForChild("PlayerGui") }
			pcall(function()
				table.insert(roots, game:GetService("CoreGui"))
			end)
			for _, root in ipairs(roots) do
				pcall(function()
					hook(root.DescendantAdded, function(x)
						if x:IsA("GuiObject") then
							addImage(x)
						elseif x.Name == "Head" then
							add(x)
						end
					end)
					for _, x in ipairs(root:GetDescendants()) do
						add(x)
						addImage(x)
					end
				end)
			end
			local watching = false
			watchTexts = function()
				if watching then
					return
				end
				watching = true
				for _, root in ipairs(roots) do
					pcall(function()
						hook(root.DescendantAdded, addText)
						for _, x in ipairs(root:GetDescendants()) do
							addText(x)
						end
					end)
				end
			end
			local wait = 0
			hook(f.Heartbeat, function(dt)
				wait += dt
				local check = wait > 1.5
				if check then
					wait = 0
				end
				if check then
					local anything = not o.Streamer and (o.Headless or o.Korblox or o.Crown or o.RoyalCrown or o.Horns or o.Halo)
					local todo = {}
					for image, state in pairs(images) do
						table.insert(todo, { image, state })
					end
					for _, item in ipairs(todo) do
						pcall(function()
							local image, state = item[1], item[2]
							local kind = anything and image.Parent and pictureKind(image)
							if kind then
								cover(image, state, kind)
							else
								uncover(image, state)
							end
						end)
					end
				end
				for model, state in pairs(found) do
					if check and not model.Parent and not state.sig then
						found[model] = nil
						continue
					end
					pcall(function()
						if check then
							if model.Parent and mine(model) then
								apply(model, state)
							elseif state.sig then
								undo(state)
							end
						end
						for _, item in ipairs(state.added or {}) do
							item.p.CFrame = item.base.CFrame * item.rel
						end
					end)
				end
			end)
		end
		function ah(ak)
			if ak == "Aura" then
				return true
			end
			if ak == "Crown" and o.RoyalCrown then
				return false
			end
			return o[ak]
		end
		function ai()
			f:UnbindFromRenderStep("VisualProX")
			if a.VisualProXFrame then
				a.VisualProXFrame:Disconnect()
				a.VisualProXFrame = nil
			end
			for ak, al in pairs(af) do
				ak.Transparency = al
			end
			table.clear(af)
			if r then
				r:Destroy()
			end
			r, y, ag = nil, nil, nil
			table.clear(J)
			L += 1
			table.clear(z)
			table.clear(A)
		end
		function aj()
			ai()
			local ak = j.Character
			if not ak then
				return
			end
			s = ak:WaitForChild("HumanoidRootPart")
			local al = ak:WaitForChild("Humanoid")
			local am = al.RigType == Enum.HumanoidRigType.R15
			t = -(s.Size.Y / 2 + (am and al.HipHeight or 2))
			r = new("Folder", { Name = "VisualProFX" }, workspace)
			for _, step in ipairs({ { "wings", ac }, { "halo", _ }, { "wingfx", ab }, { "crown", Z }, { "orbs", ad }, { "aura", ae }, { "hats", buildHats } }) do
				local ok, problem = pcall(step[2])
				if not ok then
					warn("VisualProX " .. step[1] .. ": " .. tostring(problem))
				end
			end
			y = new("Highlight", {
				Adornee = ak,
				FillTransparency = 1,
				OutlineColor = tint(0, "Outline"),
			}, r)
			table.insert(A, { o = y, tone = 0, group = "Outline" })
			local an, ao, ap, aq = {}, {}, 0, false
			f:BindToRenderStep("VisualProX", Enum.RenderPriority.Last.Value + 1, function(ar)
				if not ak.Parent then
					return
				end
				B += ar
				ap += ar
				local as = ap >= (q and 0.1 or 0.05)
				if as then
					ap = 0
					for au, av in ipairs(A) do
						local aw = colorOf(av.group)
						if aw and aw.rb then
							paint(av)
						end
					end
				end
				local au, av = body(ak, "UpperTorso", "Torso"), body(ak, "Head", "Head")
				if not au or not av then
					return
				end
				local aw = au.CFrame
				if s.Parent then
					aw = s.CFrame
				end
				local ax, ay = au.CFrame * Q1_(0, am and -0.2 or 0, 0), av.CFrame * Q1_(0, -1.5, 0)
				local az, aA = { Wings = ax, RoyalCrown = ay, Halo = ay, Crown = ay }, workspace.CurrentCamera
				local aB = (aA.CFrame.Position - av.Position).Magnitude < (aq and 4.5 or 3.5)
					or (not o.ThirdPerson and av.LocalTransparencyModifier > 0.6 and (aA.CFrame.Position - av.Position).Magnitude < 6)
				if aB ~= aq then
					aq, as = aB, true
				end
				if as then
					for aC, aD in ipairs(A) do
						if aD.fx then
							local aE, aF = aD.o, not aB
							if aD.group == "WingFx" or aD.group == "WingEdge" or aD.group == "WingInnate" then
								aF = aF and o.Wings
							end
							if aD.group == "HaloInnate" then
								aF = aF and o.Halo
							end
							if aD.group == "Orbs" then
								aF = aF and o.Orbs
							end
							if aE.Enabled ~= aF then
								aE.Enabled = aF
								if not aF and (aE:IsA("ParticleEmitter") or aE:IsA("Trail")) then
									aE:Clear()
								end
							end
						end
					end
				end
				local aC = 0
				for aD, aE in ipairs(z) do
					local aF = not aB and ah(aE.group)
					local aG = aF and aE.alpha or 1
					if aE.shown ~= aG then
						aE.p.Transparency = aG
						aE.shown = aG
					end
					if aF then
						local aH, aI = pcall(aE.cf)
						if not aH and not aE.failed then
							aE.failed = true
							warn("VisualProX: " .. tostring(aI))
						end
						local rel = aH and aI or Q1_(0, -500, 0)
						if aE.group == "Crown" or aE.group == "RoyalCrown" or aE.group == "Halo" then
							pin(aE.p, av, Q1_(0, -1.5, 0) * rel)
						else
							aC += 1
							an[aC] = aE.p
							ao[aC] = (az[aE.group] or aw) * rel
						end
					end
				end
				for aD = #an, aC + 1, -1 do
					an[aD], ao[aD] = nil, nil
				end
				local aD = pcall(workspace.BulkMoveTo, workspace, an, ao, Enum.BulkMoveMode.FireCFrameChanged)
				if not aD then
					for aE, aF in ipairs(an) do
						aF.CFrame = ao[aE]
					end
				end
				y.Enabled = o.Outline and not aB
				updateHats(av, aB)
				avatar(ak)
			end)

		end
	end
	local function copy(ak)
		return table.clone(ak)
	end
	local function snapshot()
		return {
			theme = { m.R, m.G, m.B },
			rainbow = n,
			on = copy(o),
			selected = copy(p),
			cross = copy(C),
			autoExec = M,
			colors = copy(D),
			korbloxY = F,
			haloY = G,
			hornY = H,
			royalY = I,
			lite = q,
		}
	end
	local function restore(ak)
		if type(ak) ~= "table" then
			return
		end
		if ak.theme then
			m = Color3.new(ak.theme[1], ak.theme[2], ak.theme[3])
		end
		n, M = ak.rainbow == true, ak.autoExec == true
		if ak.lite ~= nil then
			q = ak.lite == true
		end
		F, G, H = ak.korbloxY or 0, ak.haloY or 0, ak.hornY or 0
		I = ak.royalY or 0
		table.clear(D)
		for al, am in pairs(ak.colors or {}) do
			D[al] = am.h and am or { h = am[1], s = am[2], v = am[3] }
		end
		for al, am in pairs({ on = o, selected = p, cross = C }) do
			for an, ao in pairs(ak[al] or {}) do
				am[an] = ao
			end
		end
	end
	local function writeStore()
		N.last = snapshot()
		if not S then
			return
		end
		pcall(function()
			if makefolder and not (isfolder and isfolder(O)) then
				makefolder(O)
			end
			writefile(Q, d:JSONEncode(N))
		end)
	end
	local function fileExists(ak)
		if not S then
			return false
		end
		local al, am = pcall(isfile, ak)
		return al and am == true
	end
	if fileExists(Q) then
		local ak, al = pcall(function()
			return d:JSONDecode(readfile(Q))
		end)
		if ak and type(al) == "table" then
			N = al
			N.presets = N.presets or {}
			N.auto = N.auto or 0
			local am, an = pcall(restore, N.presets[tostring(N.auto)] or N.last)
			if not am then
				warn("VisualProX: ข้อมูลเซฟเก่าเสีย " .. tostring(an))
			end
		end
	end
	local ak, al =
		queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport),
		false
	pcall(function()
		hook(j.OnTeleport, function()
			if M and ak and not al then
				al = true
				writeStore()
				local url = a.VisualProXURL
				if type(url) == "string" then
					local quoted = string.format("%q", url)
					pcall(ak, "getgenv().VisualProXURL=" .. quoted .. " loadstring(game:HttpGet(" .. quoted .. "))()")
				else
					pcall(ak, 'if isfile("' .. R .. '") then loadstring(readfile("' .. R .. '"))() end')
				end
			end
		end)
	end)
	local am, an, ao, ap
	local PV = {}
	do
		am = {
			"ลูกศร",
			"กากบาท",
			"จุด",
			"วงกลม",
			"กรอบมุม",
			"ตัว X",
			"ดาว",
			"สามเหลี่ยม",
		}
		local aq = l:FindFirstChild("VisualProCross")
		if aq then
			aq:Destroy()
		end
		an = new(
			"ScreenGui",
			{ Name = "VisualProCross", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 10 },
			l
		)
		local ar = new("Frame", { Size = Q5_(), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1 }, an)
		local as, au =
			new(
				"TextLabel",
				{
					Text = "cozygoated.win",
					Font = Enum.Font.Arcade,
					TextSize = 18,
					AnchorPoint = Q6_(0.5, 0),
					Position = Q4_(0, 34),
					Size = Q4_(220, 22),
					BackgroundTransparency = 1,
					TextStrokeTransparency = 0.2,
				},
				ar
			),
			{}
		local function seg(av, aw, ax, ay, az)
			local aA = new("Frame", { AnchorPoint = Q6_(0.5, 0.5), BorderSizePixel = 0 }, ar)
			table.insert(au, { f = aA, x = Q13_(av) * aw, y = Q12_(av) * aw, w = ax, h = ay, turn = az or 0 })
		end
		local function line(av, aw, ax, ay)
			local az, aA, aB, aC = ax - av, ay - aw, (av + ax) / 2, (aw + ay) / 2
			seg(
				math.atan2(aC, aB),
				math.sqrt(aB * aB + aC * aC),
				math.sqrt(az * az + aA * aA) + 1,
				2,
				math.deg(math.atan2(aA, az))
			)
		end
		function ao()
			for av, aw in ipairs(au) do
				aw.f:Destroy()
			end
			table.clear(au)
			local av, aw = math.pi / 2, am[C.style] or am[1]
			if aw == "ลูกศร" then
				for ax = 1, 4 do
					local ay = ax * av + av / 2
					for az = 0, 6 do
						seg(ay, 8 + az * 2, 2 + az * 2, 3, math.deg(ay) + 90)
					end
				end
				seg(0, 0, 4, 4)
			elseif aw == "กากบาท" or aw == "ตัว X" then
				for ax = 1, 4 do
					local ay = ax * av + (aw == "ตัว X" and av / 2 or 0)
					seg(ay, 12, 12, 3, math.deg(ay))
				end
			elseif aw == "จุด" then
				seg(0, 0, 7, 7)
			elseif aw == "วงกลม" then
				for ax = 1, 32 do
					local ay = ax / 32 * math.pi * 2
					if ax % 8 ~= 0 then
						seg(ay, 16, 4, 2, math.deg(ay) + 90)
					end
				end
				seg(0, 0, 3, 3)
			elseif aw == "กรอบมุม" then
				for ax, ay in ipairs({ -1, 1 }) do
					for az, aA in ipairs({ -1, 1 }) do
						line(ay * 16, aA * 16, ay * 7, aA * 16)
						line(ay * 16, aA * 16, ay * 16, aA * 7)
					end
				end
				seg(0, 0, 3, 3)
			else
				local ax, ay = 5, 2
				if aw == "สามเหลี่ยม" then
					ax, ay = 3, 1
				end
				local function pt(az)
					local aA = az / ax * math.pi * 2 - av
					return Q13_(aA) * 18, Q12_(aA) * 18
				end
				for az = 1, ax do
					local aA, aB = pt(az)
					local aC, aD = pt(az + ay)
					line(aA, aB, aC, aD)
				end
			end
		end
		function PV.cross(style, parent)
			local oldHolder, oldList, oldStyle = ar, au, C.style
			ar = new("Frame", { Size = Q5_(), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1 }, parent)
			au, C.style = {}, style
			ao()
			for _, part in ipairs(au) do
				part.f.Position = Q4_(part.x, part.y)
				part.f.Size = Q4_(part.w, part.h)
				part.f.Rotation = part.turn
				part.f.BackgroundColor3 = tint(0, "Cross")
			end
			ar, au, C.style = oldHolder, oldList, oldStyle
		end
		ap = 0
		hook(f.RenderStepped, function(av)
			an.Enabled = C.on
			if not C.on then
				return
			end
			ap = C.speed == 0 and 0 or ap + av * C.speed
			local aw = workspace.CurrentCamera.ViewportSize
			local ax = math.clamp(math.min(aw.X, aw.Y) / 800, 0.55, 1)
			local ay, az, aA, aB = Q13_(ap), Q12_(ap), C.size * ax, tint(0, "Cross")
			for aC, aD in ipairs(au) do
				aD.f.Position = Q4_((aD.x * ay - aD.y * az) * aA, (aD.x * az + aD.y * ay) * aA)
				aD.f.Size = Q4_(aD.w * aA, aD.h * aA)
				aD.f.Rotation = aD.turn + math.deg(ap)
				aD.f.BackgroundColor3 = aB
			end
			as.Position = Q4_(0, 24 * aA + 6)
			as.TextSize = math.max(10, math.floor(16 * ax))
			as.TextColor3 = aB
		end)
	end
	local aq = {
		play = function() end,
		finish = function() end,
		sky = function() end,
		calibrate = function() end,
		stopTracer = function() end,
	}
	xpcall(function()
		local ar, as, au, av =
			game:GetService("Lighting"),
			game:GetService("SoundService"),
			{
				load = { "rbxasset://sounds/electronicpingshort.wav", { 0.8, 1.2 } },
				on = { "rbxasset://sounds/electronicpingshort.wav", { 1.4 } },
				off = { "rbxasset://sounds/electronicpingshort.wav", { 0.6 } },
				death = { "rbxasset://sounds/electronicpingshort.wav", { 0.6, 0.45, 0.3 } },
				kill = { "rbxasset://sounds/electronicpingshort.wav", { 1.5, 2, 2.6 } },
			},
			{ load = "SoundLoad", on = "SoundToggle", off = "SoundToggle", death = "SoundDeath", kill = "SoundKill" }
		local function snd(name, file, ...)
			return { name, "rbxasset://sounds/" .. file, { ... } }
		end
		aq.choices = {
			kill = {
				snd("ปิ๊งไต่ระดับ", "electronicpingshort.wav", 1.5, 2, 2.6),
				snd("ชัยชนะ", "victory.wav", 1),
				snd("ฟันดาบ", "swordslash.wav", 1),
				snd("พุ่งแทง", "swordlunge.wav", 1.1),
				snd("ชักดาบ", "unsheath.wav", 1.2),
				snd("ดีดนิ้ว", "snap.mp3", 1, 1.3),
				snd("คลิกรัว", "clickfast.wav", 1, 1.2, 1.5),
				snd("จรวด", "Rocket shot.wav", 1),
				snd("ระเบิด", "collide.wav", 0.8),
				snd("เหรียญ", "electronicpingshort.wav", 2, 3),
			},
			death = {
				snd("ปิ๊งดับวูบ", "electronicpingshort.wav", 0.6, 0.45, 0.3),
				snd("อูฟ (คลาสสิก)", "uuhhh.mp3", 1),
				snd("โอ๊ย", "ouch.ogg", 1),
				snd("อูฟเสียงทุ้ม", "uuhhh.mp3", 0.55),
				snd("อูฟเสียงแหลม", "uuhhh.mp3", 1.7),
				snd("ระเบิด", "collide.wav", 0.6),
				snd("เบสหนัก", "bass.wav", 0.7),
				snd("ดาบเก็บฝัก", "unsheath.wav", 0.6),
				snd("สัญญาณขาด", "electronicpingshort.wav", 0.8, 0.8, 0.25),
			},
		}
		-- own files in the VisualProX folder: kill.mp3 and death.mp3
		function aq.pick(kind)
			local list = aq.choices[kind]
			local index = p[kind == "kill" and "KillSound" or "DeathSound"]
			if index == 0 then
				return { "ไฟล์ของฉัน", nil, { 1 } }
			end
			return list[index] or list[1]
		end
		function aq.play(aw, ax)
			if not ax and o[av[aw]] == false then
				return
			end
			local id, speeds = au[aw][1], au[aw][2]
			if aq.choices[aw] then
				local choice = aq.pick(aw)
				id, speeds = choice[2], choice[3]
				if not id then
					local path = O .. "/" .. aw .. ".mp3"
					if getcustomasset and fileExists(path) then
						local ok, asset = pcall(getcustomasset, path)
						id = ok and asset or nil
					end
					if not id then
						id, speeds = au[aw][1], au[aw][2]
					end
				end
			end
			for ay, az in ipairs(speeds) do
				task.delay((ay - 1) * 0.14, function()
					local aA = new("Sound", { SoundId = id, PlaybackSpeed = az, Volume = 1.5 }, as)
					aA:Play()
					task.delay(5, function()
						aA:Destroy()
					end)
				end)
			end
		end
		local aw, ax, ay, az, aA = 0, 0, {}, nil, 0
		local function killed(aB)
			if os.clock() - aw < 0.6 then
				return
			end
			aw = os.clock()
			if p.KillSound or p.Finisher == "Off" or o.SoundFinish == false then
				aq.play("kill")
			end
			if not aB and os.clock() - aA < 2 then
				aB = az
			end
			local aC = aB and aB:FindFirstChild("HumanoidRootPart")
			aq.finish(aC and aC.Position)
		end
		local function died()
			if os.clock() - ax < 3 then
				return
			end
			ax = os.clock()
			aq.play("death")
		end
		local aB = setmetatable({}, { __mode = "k" })
		local function dropConns(aC)
			for aD, aE in ipairs(aB[aC] or {}) do
				aE:Disconnect()
				local aF = table.find(b, aE)
				if aF then
					table.remove(b, aF)
				end
			end
			aB[aC] = nil
		end
		hook(e.PlayerRemoving, dropConns)
		local function watchCharacter(aC, aD)
			dropConns(aC)
			task.spawn(function()
				local aE = aD:WaitForChild("Humanoid", 10)
				if not aE then
					return
				end
				local function dead()
					if aC == j then
						return died()
					end
					for aF, aG in ipairs({ "creator", "Creator", "killer", "Killer" }) do
						local aH = aE:FindFirstChild(aG)
						if aH and aH:IsA("ObjectValue") and aH.Value == j then
							return killed(aD)
						end
					end
					if ay[aD] and os.clock() - ay[aD] < 1.5 then
						ay[aD] = nil
						killed(aD)
					end
				end
				if aC.Character ~= aD then
					return
				end
				dropConns(aC)
				aB[aC] = { hook(aE.Died, dead), hook(aE.HealthChanged, function(aF)
					if aF <= 0 then
						dead()
					end
				end) }
			end)
		end
		local function watchPlayer(aC)
			hook(aC.CharacterAdded, function(aD)
				watchCharacter(aC, aD)
			end)
			if aC.Character then
				watchCharacter(aC, aC.Character)
			end
		end
		for aC, aD in ipairs(e:GetPlayers()) do
			watchPlayer(aD)
		end
		hook(e.PlayerAdded, watchPlayer)
		local function isScore(aC)
			aC = aC:lower()
			for aD, aE in ipairs({ "death", "killedby", "killed_by", "timeskilled" }) do
				if aC:find(aE, 1, true) then
					return false
				end
			end
			return aC:find("kill") ~= nil and not aC:find("streak")
				or aC == "kos"
				or aC == "ko"
				or aC:find("elim") ~= nil
		end
		local function watchValue(aC)
			if not (aC:IsA("IntValue") or aC:IsA("NumberValue")) or not isScore(aC.Name) then
				return
			end
			local aD = aC.Value
			hook(aC.Changed, function(aE)
				if aE > aD then
					killed()
				end
				aD = aE
			end)
		end
		for aC, aD in ipairs(j:GetDescendants()) do
			watchValue(aD)
		end
		hook(j.DescendantAdded, watchValue)
		local aC = {}
		for aD, aE in pairs(j:GetAttributes()) do
			aC[aD] = aE
		end
		hook(j.AttributeChanged, function(aD)
			local aE = j:GetAttribute(aD)
			if type(aE) == "number" and isScore(aD) and aE > (aC[aD] or 0) then
				killed()
			end
			aC[aD] = aE
		end)
		if o.Tracer == nil then
			o.Tracer = true
		end
		p.Tracer = p.Tracer or "Laser"
		aa.Tracer = { h = 0.52, s = 0.85, v = 1 }
		local aD, aE, aF, aG, aH = {}, {}, 0, 0, new("Folder", { Name = "VisualProTracer" }, workspace)
		local function shoot()
			if os.clock() - aF < 0.09 then
				return
			end
			aF = os.clock()
			local aI, aJ = workspace.CurrentCamera, j.Character
			if not aJ then
				return
			end
			local aK = aI.ViewportSize
			local aL, aM = aI:ViewportPointToRay(aK.X / 2, aK.Y / 2), { aJ, aI, aH }
			for aN, aO in ipairs({ "VisualProFX", "VisualProSky" }) do
				local aP = workspace:FindFirstChild(aO)
				if aP then
					table.insert(aM, aP)
				end
			end
			local aN = RaycastParams.new()
			aN.FilterType, aN.FilterDescendantsInstances = Enum.RaycastFilterType.Exclude, aM
			local aO = workspace:Raycast(aL.Origin, aL.Direction * 700, aN)
			local aP, aQ =
				aO and aO.Position or aL.Origin + aL.Direction * 700,
				aO and aO.Instance:FindFirstAncestorOfClass("Model")
			if aQ and aQ:FindFirstChildOfClass("Humanoid") then
				ay[aQ] = os.clock()
				az, aA = aQ, os.clock()
			end
			if not o.Tracer then
				return
			end
			local aR, aS, aT =
				aJ:FindFirstChild("Head"),
				aJ:FindFirstChild("RightHand") or aJ:FindFirstChild("Right Arm"),
				aI.CFrame * Q0_(0.7, -0.55, -2)
			if aR and aS and (aI.CFrame.Position - aR.Position).Magnitude > 2 then
				aT = aS.Position
			end
			local aU, aV =
				tint(0, "Tracer"),
				new(
					"Part",
					{
						Size = Vector3.one,
						CFrame = Q1_(aT),
						Transparency = 1,
						Anchored = true,
						CanCollide = false,
						CanTouch = false,
						CanQuery = false,
					},
					aH
				)
			local aW = { part = aV, born = os.clock(), beams = {}, balls = {} }
			local function at(aX)
				return new("Attachment", { Position = aX - aT }, aV)
			end
			local function line(aX, aY, aZ, a_, a0)
				local a1 = new(
					"Beam",
					{
						Attachment0 = aX,
						Attachment1 = aY,
						Width0 = aZ,
						Width1 = aZ,
						FaceCamera = true,
						Color = Q8_(a_),
						LightEmission = 1,
						LightInfluence = 0,
						Brightness = 3,
					},
					aV
				)
				table.insert(aW.beams, { o = a1, width = aZ, alpha = a0 })
			end
			local function orb(aX, aY)
				local aZ = new(
					"Part",
					{
						Shape = Enum.PartType.Ball,
						Size = Vector3.one * aX,
						Position = aP,
						Color = aY,
						Material = Enum.Material.Neon,
						Anchored = true,
						CanCollide = false,
						CanTouch = false,
						CanQuery = false,
					},
					aV
				)
				table.insert(aW.balls, { o = aZ, size = aX })
			end
			if p.Tracer == "Bolt" then
				local aX = at(aT)
				for aY = 1, 10 do
					local aZ = aY == 10 and Q9_
						or Q0_(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 1.6
					local a_ = at(aT:Lerp(aP, aY / 10) + aZ)
					line(aX, a_, 0.3, aU, 0.3)
					line(aX, a_, 0.08, T, 0)
					aX = a_
				end
			elseif p.Tracer == "Twin" then
				local aX = aI.CFrame.RightVector * 0.35
				for aY, aZ in ipairs({ -1, 1 }) do
					line(at(aT + aX * aZ), at(aP + aX * aZ * 0.2), 0.16, aU, 0)
				end
			else
				local aX, aY = at(aT), at(aP)
				line(aX, aY, 0.55, aU, 0.55)
				line(aX, aY, 0.14, aU, 0)
				line(aX, aY, 0.05, T, 0)
			end
			orb(0.5, T)
			orb(1.3, aU)
			table.insert(aD, aW)
		end
		hook(f.RenderStepped, function()
			for aI = #aD, 1, -1 do
				local aJ = aD[aI]
				local aK = (os.clock() - aJ.born) / 0.35
				if aK >= 1 then
					aJ.part:Destroy()
					table.remove(aD, aI)
				else
					for aL, aM in ipairs(aJ.beams) do
						aM.o.Transparency = Q7_(aM.alpha + (1 - aM.alpha) * aK)
						aM.o.Width0, aM.o.Width1 = aM.width * (1 - aK * 0.6), aM.width * (1 - aK * 0.6)
					end
					for aL, aM in ipairs(aJ.balls) do
						aM.o.Size = Vector3.one * aM.size * (1 + aK)
						aM.o.Transparency = 0.2 + aK * 0.8
					end
				end
			end
			if next(aE) then
				shoot()
			end
		end)
		local aI = false
		local function real()
			aI = true
			table.clear(aE)
			shoot()
		end
		local function gunName(aJ)
			aJ = aJ:lower()
			if aJ:find("reload") or aJ:find("empty") or aJ:find("hit") or aJ:find("dry") then
				return false
			end
			return aJ:find("fire") ~= nil or aJ:find("shoot") ~= nil or aJ:find("shot") ~= nil or aJ:find("bang") ~= nil
		end
		local function ammoName(aJ)
			aJ = aJ:lower()
			return aJ:find("ammo") ~= nil or aJ:find("clip") ~= nil or aJ:find("bullet") ~= nil or aJ == "mag"
		end
		local function watch(aJ)
			if aJ:IsA("Sound") then
				if aJ.Looped or not gunName(aJ.Name) then
					return
				end
				hook(aJ.Played, real)
				task.defer(function()
					if aJ.Parent and aJ.IsPlaying then
						real()
					end
				end)
			elseif (aJ:IsA("IntValue") or aJ:IsA("NumberValue")) and ammoName(aJ.Name) then
				local aK = aJ.Value
				hook(aJ.Changed, function(aL)
					if aL < aK and aK - aL <= 10 then
						real()
					end
					aK = aL
				end)
			elseif aJ:IsA("Tool") or aJ:IsA("Model") then
				local aK = aJ:GetAttributes()
				hook(aJ.AttributeChanged, function(aL)
					local aM = aJ:GetAttribute(aL)
					if
						ammoName(aL)
						and type(aM) == "number"
						and type(aK[aL]) == "number"
						and aM < aK[aL]
						and aK[aL] - aM <= 10
					then
						real()
					end
					aK[aL] = aM
				end)
			end
		end
		local function watchRoot(aJ)
			for aK, aL in ipairs(aJ:GetDescendants()) do
				watch(aL)
			end
			hook(aJ.DescendantAdded, watch)
			hook(aJ.ChildAdded, function(aK)
				if aK:IsA("Tool") or aK:IsA("Model") then
					aI = false
				end
			end)
		end
		local function watchChar(aJ)
			table.clear(aE)
			aI = false
			watchRoot(aJ)
		end
		hook(j.CharacterAdded, function()
			task.delay(2, function()
				for aJ = #b, 1, -1 do
					if not b[aJ].Connected then
						table.remove(b, aJ)
					end
				end
			end)
		end)
		hook(j.CharacterAdded, watchChar)
		if j.Character then
			watchChar(j.Character)
		end
		watchRoot(workspace.CurrentCamera)
		local aJ = setmetatable({ [workspace.CurrentCamera] = true }, { __mode = "k" })
		hook(workspace:GetPropertyChangedSignal("CurrentCamera"), function()
			local aK = workspace.CurrentCamera
			if aK and not aJ[aK] then
				aJ[aK] = true
				watchRoot(aK)
			end
		end)
		local function fireStart(aK)
			if aI then
				return
			end
			aE[aK] = true
			shoot()
		end
		hook(h.InputBegan, function(aK, aL)
			if aK.UserInputType == Enum.UserInputType.MouseButton1 and not aL and not h.TouchEnabled then
				local aM = j.Character
				local aN = aM and aM:FindFirstChild("Head")
				if
					aN
					and (
						aM:FindFirstChildOfClass("Tool")
						or (workspace.CurrentCamera.CFrame.Position - aN.Position).Magnitude < 2
					)
				then
					fireStart(aK)
				end
			elseif aK.UserInputType == Enum.UserInputType.Touch then
				local aM = workspace.CurrentCamera.ViewportSize
				if aG > 0 then
					if os.clock() - aG > 0.4 then
						aG = 0
						C.fx, C.fy = aK.Position.X / aM.X, aK.Position.Y / aM.Y
						writeStore()
						notify("บันทึกตำแหน่งปุ่มยิงแล้ว")
					end
				elseif C.fx then
					local aN, aO = aK.Position.X - C.fx * aM.X, aK.Position.Y - C.fy * aM.Y
					if aN * aN + aO * aO < 55 * 55 then
						fireStart(aK)
					end
				end
			end
		end)
		hook(h.InputEnded, function(aK)
			aE[aK] = nil
		end)
		function aq.calibrate()
			aG = os.clock()
			notify("แตะที่ปุ่มยิงของเกมหนึ่งครั้ง")
		end
		do
			p.Finisher = p.Finisher or "Lightning"
			aa.Finisher = { h = 0.55, s = 0.75, v = 1 }
			local function fxPart(aK, aL, aM, aN, aO, aP)
				return new(
					"Part",
					{
						Size = aL,
						CFrame = aM,
						Color = aN,
						Transparency = aO,
						Shape = aP or Enum.PartType.Block,
						Material = Enum.Material.Neon,
						Anchored = true,
						CanCollide = false,
						CanTouch = false,
						CanQuery = false,
						CastShadow = false,
					},
					aK
				)
			end
			local function animate(aK, aL, aM)
				i:Create(aK, TweenInfo.new(aL, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), aM):Play()
			end
			local function burst(aK, aL, aM, aN, aO, aP)
				local aQ = fxPart(aK, Vector3.one, Q1_(aL), aM, 1)
				local aR = new(
					"ParticleEmitter",
					{
						Texture = VPXSPK,
						Color = Q8_(aM),
						LightEmission = 1,
						Rate = 0,
						Lifetime = Q10_(0.6, 1.3),
						Speed = Q10_(aO * 0.4, aO),
						SpreadAngle = Q6_(180, 180),
						Drag = 3,
						Size = Q7_(aP, 0),
					},
					aQ
				)
				aR:Emit(q and math.floor(aN / 2) or aN)
			end
			local function shock(aK, aL, aM, aN, aO)
				local aP =
					fxPart(aK, Q0_(0.15, 2, 2), Q1_(aL) * Q2_(0, 0, math.pi / 2), aM, 0.35, Enum.PartType.Cylinder)
				animate(aP, aO, { Size = Q0_(0.05, aN * 2, aN * 2), Transparency = 1 })
				local aQ = fxPart(aK, Vector3.one * 2, Q1_(aL + Q0_(0, 2, 0)), T, 0.2, Enum.PartType.Ball)
				animate(aQ, aO * 0.7, { Size = Vector3.one * aN, Transparency = 1, Color = aM })
			end
			local aK = {}
			function aK.Lightning(aL, aM, aN)
				local aO = aM + Q0_(0, 45, 0)
				for aP = 1, 9 do
					local aQ = aM + Q0_(0, 45 - aP * 5, 0)
					if aP < 9 then
						aQ += Q0_(math.random(-20, 20) / 10, 0, math.random(-20, 20) / 10)
					end
					local aR = (aQ - aO).Magnitude
					for aS, aT in ipairs({ { 0.35, T, 0 }, { 1.1, aN, 0.6 } }) do
						local aU = fxPart(aL, Q0_(aT[1], aT[1], aR), Q11_((aO + aQ) / 2, aQ), aT[2], aT[3])
						animate(aU, 0.55, { Size = Q0_(0.02, 0.02, aR), Transparency = 1 })
					end
					aO = aQ
				end
				shock(aL, aM + Q0_(0, -2.5, 0), aN, 11, 0.6)
				burst(aL, aM, aN, 70, 35, 0.6)
			end
			function aK.Soul(aL, aM, aN)
				shock(aL, aM + Q0_(0, -2.5, 0), aN, 7, 1)
				local aO = fxPart(aL, Vector3.one * 1.4, Q1_(aM), T, 0.1, Enum.PartType.Ball)
				animate(aO, 1.8, { CFrame = Q1_(aM + Q0_(0, 14, 0)), Transparency = 1, Color = aN })
				for aP = 1, 10 do
					local aQ = aP / 10 * U
					local aR = fxPart(aL, Q0_(0.2, 1.6, 0.2), Q1_(aM + Q0_(Q13_(aQ) * 4, -2, Q12_(aQ) * 4)), aN, 0.1)
					animate(
						aR,
						1.4,
						{ CFrame = Q1_(aM + Q0_(Q13_(aQ + 2) * 0.5, 10, Q12_(aQ + 2) * 0.5)) * Q2_(0, aQ, 1), Transparency = 1 }
					)
				end
				burst(aL, aM, aN, 45, 10, 0.5)
			end
			function aK.Nova(aL, aM, aN)
				shock(aL, aM, aN, 16, 0.8)
				for aO = 1, q and 10 or 18 do
					local aP = Random.new(aO):NextUnitVector()
					local aQ = fxPart(aL, Q0_(0.3, 0.3, 1), Q11_(aM, aM + aP), aN, 0)
					animate(
						aQ,
						0.7,
						{ CFrame = Q11_(aM + aP * 11, aM + aP * 12), Size = Q0_(0.02, 0.02, 6), Transparency = 1 }
					)
				end
				burst(aL, aM, aN, 90, 45, 0.8)
			end
			local aL
			local function banner(aM)
				if aL then
					aL:Destroy()
				end
				aL = new(
					"TextLabel",
					{
						Text = "FINISHED",
						Font = Enum.Font.Arcade,
						TextSize = 64,
						TextColor3 = aM,
						TextStrokeTransparency = 0,
						AnchorPoint = Q6_(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.22),
						Size = Q4_(400, 70),
						BackgroundTransparency = 1,
					},
					an
				)
				animate(aL, 0.35, { TextSize = 40 })
				local aN = aL
				task.delay(0.8, function()
					animate(aN, 0.4, { TextTransparency = 1, TextStrokeTransparency = 1 })
					task.delay(0.5, function()
						aN:Destroy()
					end)
				end)
			end
			local aM = {
				Lightning = { { 0.2, 0, 3 }, { 0.32, 0.07, 2 }, { 2.6, 0, 1 }, { 1.9, 0.05, 0.8 } },
				Soul = { { 0.5, 0, 1.5 }, { 0.75, 0.16, 1.3 }, { 1, 0.32, 1.2 }, { 1.5, 0.5, 1 } },
				Nova = { { 0.18, 0, 3 }, { 0.6, 0.05, 1.5 }, { 1.2, 0.12, 1.2 }, { 1.8, 0.2, 1 }, { 2.4, 0.3, 0.8 } },
			}
			local function sound(aN, aO, aP, aQ)
				task.delay(aP, function()
					local aR = new("Sound", { SoundId = aN, PlaybackSpeed = aO, Volume = aQ }, as)
					aR:Play()
					task.delay(8, function()
						aR:Destroy()
					end)
				end)
			end
			local function finishSound(aN)
				if o.SoundFinish == false then
					return
				end
				if getcustomasset and fileExists(O .. "/finish.mp3") then
					local aO, aP = pcall(getcustomasset, O .. "/finish.mp3")
					if aO then
						sound(aP, 1, 0, 2)
						return
					end
				end
				for aO, aP in ipairs(aM[aN]) do
					sound("rbxasset://sounds/electronicpingshort.wav", aP[1], aP[2], aP[3])
				end
			end
			function aq.finish(aN)
				local aO = aK[p.Finisher]
				if not aO or not aH.Parent then
					return
				end
				local aP = tint(0, "Finisher")
				banner(aP)
				finishSound(p.Finisher)
				if not aN then
					return
				end
				local aQ = new("Folder", {}, aH)
				aO(aQ, aN, aP)
				task.delay(2.5, function()
					aQ:Destroy()
				end)
			end
		end
		function aq.stopTracer()
			aH:Destroy()
		end
		do
			local aK, aL, aM, aN, aO, aP, aQ, aR, aS, aT, aU, aV =
				nil, nil, "Off", 0, nil, {}, {}, nil, 0, 2, Q3_, NumberSequenceKeypoint.new
			local function colors(aW)
				if #aW == 1 then
					return Q8_(aW[1])
				end
				local aX = {}
				for aY, aZ in ipairs(aW) do
					aX[aY] = ColorSequenceKeypoint.new((aY - 1) / (#aW - 1), aZ)
				end
				return Q8_(aX)
			end
			local function fade(aW, aX)
				return Q7_({ aV(0, 1), aV(aX or 0.5, aW), aV(1, 1) })
			end
			local function att(aW)
				return new("Attachment", { Position = aW or Q9_ }, aL)
			end
			local function beam(aW, aX, aY, aZ, a_, a0)
				local a1 = new(
					"Beam",
					{
						Attachment0 = aW,
						Attachment1 = aX,
						Width0 = aY,
						Width1 = aY,
						Color = colors(aZ),
						Transparency = type(a_) == "number" and Q7_(a_) or a_,
						FaceCamera = true,
						LightEmission = 1,
						LightInfluence = 0,
						Segments = 20,
					},
					aL
				)
				for a2, a3 in pairs(a0 or {}) do
					a1[a2] = a3
				end
				return a1
			end
			local function ball(aW, aX, aY, aZ)
				local a_ = new(
					"Part",
					{
						Shape = Enum.PartType.Ball,
						Size = Q0_(aW, aW, aW),
						Color = aX,
						Transparency = aY,
						Material = Enum.Material.Neon,
						Anchored = true,
						CanCollide = false,
						CanTouch = false,
						CanQuery = false,
						CastShadow = false,
					},
					aK
				)
				table.insert(aQ, function(a0, a1)
					a_.CFrame = Q1_(a1 + aZ)
				end)
				return a_
			end
			local function circle(aW, aX, aY, aZ)
				local a_ = {}
				for a0 = 1, 4 do
					a_[a0] = att()
				end
				for a0 = 1, 4 do
					beam(
						a_[a0],
						a_[a0 % 4 + 1],
						aX,
						aY,
						aZ,
						{ CurveSize0 = aW * 0.5523, CurveSize1 = aW * 0.5523, Segments = 24 }
					)
				end
				return function(a0)
					for a1, a2 in ipairs(a_) do
						local a3 = a1 * math.pi / 2
						local a4 = a0 * Q0_(Q13_(a3) * aW, 0, Q12_(a3) * aW)
						a2.CFrame =
							CFrame.fromMatrix(a4, a0:VectorToWorldSpace(Q0_(-Q12_(a3), 0, Q13_(a3))), a0.UpVector)
					end
				end
			end
			local function dome(aW, aX, aY)
				return Q0_(Q13_(aW) * Q13_(aX) * aY, Q12_(aX) * aY, Q12_(aW) * Q13_(aX) * aY)
			end
			local function meteors(aW, aX, aY)
				for aZ = 1, aW do
					local a_, a0 = att(), att()
					local a1 = beam(a_, a0, 0, { aX, aY }, Q7_(0, 1), { Width0 = 3, Width1 = 0.1, Brightness = 3 })
					table.insert(aQ, function()
						local a2, a3 =
							(aN * (0.22 + (aZ % 4) * 0.04) + aZ * 0.618) % 1, math.floor(aN * 0.2 + aZ * 0.618)
						local a4, a5 =
							dome(aZ * 2.4 + a3, 0.55 + (aZ % 3) * 0.2, 520),
							Q0_(Q13_(aZ * 1.7), -0.75, Q12_(aZ * 1.7)).Unit
						local a6 = a4 + a5 * a2 * 300
						a_.Position, a0.Position = a6, a6 - a5 * (20 + Q12_(a2 * math.pi) * 90)
						a1.Enabled = a2 < 0.6
						a0.Position = a1.Enabled and a0.Position or a_.Position
					end)
				end
			end
			local function curtains(aW)
				for aX, aY in ipairs(aW) do
					local aZ = q and 24 or 36
					for a_ = 1, aZ do
						local a0, a1 = att(), att()
						beam(a0, a1, 62, aY.list, fade(0.7, 0.14), { Segments = 10, Brightness = 1.4 })
						table.insert(aQ, function()
							local a2 = a_ / aZ
							local a3, a4 =
								aY.from + a2 * 3 + Q12_(aN * 0.25 + a2 * 7 + aX) * 0.08,
								aY.r + Q12_(a2 * 11 + aN * 0.6 + aX) * 45
							local a5, a6 =
								Q0_(Q13_(a3) * a4, aY.h + Q12_(a2 * 9 + aN * 0.8) * 22, Q12_(a3) * a4),
								120 + Q12_(a2 * 23 + aN * 1.3 + aX) * 55
							a0.Position, a1.Position = a5, a5 + Q0_(Q12_(aN * 0.5 + a2 * 5) * 18, a6, 0)
						end)
					end
				end
			end
			local function weather(aW, aX, aY, aZ, a_, a0)
				local a1 = new(
					"Part",
					{ Size = Q0_(160, 1, 160), Transparency = 1, Anchored = true, CanCollide = false, CanTouch = false, CanQuery = false },
					aK
				)
				new(
					"ParticleEmitter",
					{
						Texture = a0 or VPXSPK,
						Color = colors(aW),
						Rate = q and aX / 2 or aX,
						Lifetime = Q10_(5, 8),
						Speed = Q10_(aY * 0.7, aY),
						Size = Q7_(aZ),
						RotSpeed = Q10_(-90, 90),
						Rotation = Q10_(0, 360),
						EmissionDirection = Enum.NormalId.Bottom,
						SpreadAngle = Q6_(a_, a_),
						Transparency = fade(0, 0.15),
						LightEmission = 0.8,
					},
					a1
				)
				table.insert(aQ, function(a2, a3)
					a1.CFrame = Q1_(a3 + Q0_(0, 45, 0))
				end)
			end
			local aW = {}
			function aW.Aurora()
				curtains({
					{ from = 0.4, r = 520, h = 150, list = { aU(70, 255, 180), aU(50, 190, 255), aU(140, 100, 255) } },
					{ from = 3.5, r = 560, h = 190, list = { aU(90, 255, 160), aU(70, 170, 255), aU(190, 110, 230) } },
				})
			end
			function aW.Meteor()
				meteors(q and 3 or 5, aU(255, 248, 230), aU(140, 170, 255))
			end
			function aW.Galaxy()
				meteors(2, T, aU(190, 130, 255))
			end
			function aW.Neon()
				for aX, aY in ipairs({ { 330, 2.2, 0.05 }, { 250, 1.4, -0.07 }, { 170, 2.6, 0.1 } }) do
					local aZ = circle(aY[1], aY[2], { aX == 2 and aU(255, 245, 210) or aU(255, 195, 100) }, 0.25)
					table.insert(aQ, function()
						aZ(Q1_(0, 300, 0) * Q2_(0, aN * aY[3], 0))
					end)
				end
			end
			function aW.Blood() end
			function aW.Snow()
				weather({ T }, 90, 8, 0.4, 25)
				weather({ aU(215, 232, 255) }, 24, 5, 0.9, 40)
			end
			function aW.Sakura()
				weather({ aU(255, 190, 215), aU(255, 130, 180) }, 60, 6, 0.55, 40)
			end
			function aW.Storm()
				weather({ aU(185, 205, 235) }, 160, 80, 0.2, 3)
				local aX = 3
				table.insert(aQ, function()
					if aN > aX then
						aX = aN + 3 + math.random() * 5
						aS = 0.45
					end
				end)
			end
			function aW.Cycle() end

			-- time, ambient, tint, horizon, decay, density, haze, glare, cloud cover, cloud colour,
			-- moon size, sun size, lift (how much a night look brightens when the clock is set to day)
			local function look(time, ambient, tint, color, decay, density, haze, glare, cover, cloud, moon, sun, lift)
				return {
					time = time, ambient = ambient, tint = tint, color = color, decay = decay, density = density,
					haze = haze, glare = glare, cover = cover, cloud = cloud, moon = moon, sun = sun, lift = lift,
				}
			end
			local aX = {
				Aurora = look(0, aU(70, 110, 130), aU(225, 250, 248), aU(45, 95, 120), aU(10, 25, 55), 0.26, 1, 0, 0, T, 11, 11, 0.75),
				Meteor = look(0.5, aU(80, 85, 125), aU(232, 234, 255), aU(60, 65, 120), aU(15, 18, 48), 0.24, 1.2, 0, 0.35, aU(70, 75, 120), 14, 11, 0.75),
				Galaxy = look(0, aU(110, 75, 150), aU(240, 225, 255), aU(110, 60, 165), aU(30, 10, 65), 0.3, 1.6, 0, 0, T, 9, 11, 0.75),
				Neon = look(18, aU(150, 120, 120), aU(255, 240, 225), aU(255, 185, 130), aU(130, 70, 140), 0.3, 1.8, 1.5, 0.45, aU(255, 200, 160), 11, 14, 0),
				Blood = look(0, aU(120, 50, 55), aU(255, 210, 208), aU(120, 20, 30), aU(40, 0, 8), 0.34, 2, 0.5, 0.5, aU(100, 20, 30), 32, 11, 0.4),
				Snow = look(10, aU(160, 175, 205), aU(232, 242, 255), aU(205, 220, 245), aU(130, 150, 190), 0.38, 2.4, 0, 0.75, aU(240, 245, 255), 11, 9, 0),
				Sakura = look(17.4, aU(185, 140, 160), aU(255, 232, 240), aU(255, 180, 200), aU(180, 100, 160), 0.31, 1.6, 2, 0.5, aU(255, 205, 225), 11, 16, 0),
				Storm = look(14, aU(85, 92, 112), aU(208, 218, 235), aU(85, 95, 115), aU(35, 40, 55), 0.42, 2.6, 0, 0.95, aU(75, 82, 100), 11, 5, 0),
				Cycle = look(6.4, aU(135, 135, 155), T, aU(200, 205, 225), aU(255, 150, 110), 0.3, 1.5, 1, 0.5, aU(245, 235, 235), 11, 16, 0),
			}
			local sky, air, clock, timeBefore = nil, nil, nil, nil
			function aq.resetTime()
				if timeBefore then
					ar.ClockTime = timeBefore
					timeBefore, clock = nil, nil
				end
			end
			local function restoreSky()
				if aK then
					aK:Destroy()
					aK, aL = nil, nil
				end
				for aY, aZ in ipairs(aP) do
					if aZ.enabled ~= nil then
						aZ.o.Enabled = aZ.enabled
					elseif aZ.parent then
						aZ.o.Parent = aZ.parent
					else
						aZ.o:Destroy()
					end
				end
				table.clear(aP)
				if aO then
					for aY, aZ in pairs(aO) do
						ar[aY] = aZ
					end
					aO = nil
				end
				table.clear(aQ)
				aR, sky, air, clock = nil, nil, nil, nil
			end
			function aq.sky(aY)
				if aY == aM then
					return
				end
				local previous = clock
				restoreSky()
				aM = aY
				local aZ, a_ = aX[aY], aW[aY]
				if not aZ then
					clock = previous
					return
				end
				aq.resetTime()
				for a0, a1 in ipairs(ar:GetChildren()) do
					if a1:IsA("Sky") or a1:IsA("Atmosphere") then
						table.insert(aP, { o = a1, parent = ar })
						a1.Parent = nil
					end
				end
				local a0 = workspace.Terrain:FindFirstChildOfClass("Clouds")
				if a0 then
					table.insert(aP, { o = a0, parent = workspace.Terrain })
					a0.Parent = nil
				end
				aO = {
					ClockTime = ar.ClockTime,
					Ambient = ar.Ambient,
					OutdoorAmbient = ar.OutdoorAmbient,
					Brightness = ar.Brightness,
					FogEnd = ar.FogEnd,
					FogStart = ar.FogStart,
					ExposureCompensation = ar.ExposureCompensation,
				}
				sky = aZ
				clock = previous or p.SkyTime or aZ.time
				ar.Brightness, ar.FogStart, ar.FogEnd, ar.ExposureCompensation = 2, 0, 100000, 0
				aK = new("Folder", { Name = "VisualProSky" }, workspace)
				aL = new(
					"Part",
					{ Size = Vector3.one, Transparency = 1, Anchored = true, CanCollide = false, CanTouch = false, CanQuery = false },
					aK
				)
				local function temp(a1, a2, a3)
					local a4 = new(a1, a2, a3)
					a4.Name = "VisualProSky"
					table.insert(aP, { o = a4 })
					return a4
				end
				temp("Sky", { StarCount = aY == "Storm" and 0 or 5000, MoonAngularSize = aZ.moon, SunAngularSize = aZ.sun, CelestialBodiesShown = true }, ar)
				air = temp("Atmosphere", { Color = aZ.color, Decay = aZ.decay, Density = aZ.density, Haze = aZ.haze, Glare = aZ.glare, Offset = 0.2 }, ar)
				aR = temp("ColorCorrectionEffect", { TintColor = aZ.tint, Saturation = 0.12, Contrast = 0.07 }, ar)
				temp("BloomEffect", { Intensity = 0.45, Size = 32, Threshold = 1.5 }, ar)
				if aZ.cover > 0 then
					pcall(temp, "Clouds", { Cover = aZ.cover, Density = 0.4, Color = aZ.cloud }, workspace.Terrain)
				end
				local a1, a2 = pcall(a_)
				if not a1 then
					warn("VisualProX sky: " .. tostring(a2))
				end
			end
			-- glide the clock the short way round, so changing the time never jumps
			local function glide(goal, dt)
				clock = (clock + ((goal - clock + 12) % 24 - 12) * math.min(1, dt * 4)) % 24
				-- every ClockTime write relights the map, so skip invisible steps
				if math.abs(ar.ClockTime - clock) > 0.01 then
					ar.ClockTime = clock
				end
			end
			hook(f.RenderStepped, function(aY)
				if not aO or not aL then
					if p.SkyTime then
						timeBefore = timeBefore or ar.ClockTime
						clock = clock or ar.ClockTime
						glide(p.SkyTime, aY)
					else
						aq.resetTime()
					end
					return
				end
				aN += aY
				local aZ = workspace.CurrentCamera.CFrame.Position
				aL.CFrame = Q1_(aZ)
				for a_, a0 in ipairs(aQ) do
					a0(aY, aZ)
				end
				glide(p.SkyTime or (aM == "Cycle" and (sky.time + aN * 0.4) % 24) or sky.time, aY)
				local day = math.clamp(math.sin((clock - 6) / 12 * math.pi) * 2.5, 0, 1) * sky.lift
				air.Color = sky.color:Lerp(aU(195, 210, 235), day)
				air.Decay = sky.decay:Lerp(aU(130, 150, 195), day)
				ar.Ambient = sky.ambient:Lerp(aU(140, 140, 155), day)
				ar.OutdoorAmbient = ar.Ambient
				aS = math.max(0, aS - aY * 2.5)
				aR.Brightness = aS
				aR.TintColor = sky.tint:Lerp(T, day)
			end)
		end
	end, function(ar)
		warn("VisualProX extras: " .. tostring(ar))
		notify("เสียง/ท้องฟ้าโหลดไม่ได้: " .. tostring(ar))
	end)
	local ar = ""
	if ar == "" and getcustomasset then
		pcall(function()
			if isfile(O .. "/bg.png") then
				ar = getcustomasset(O .. "/bg.png")
			end
		end)
	end
	local as = l:FindFirstChild("VisualProUI")
	if as then
		as:Destroy()
	end
	local au, av, aw, ax, ay, az, aA, aB, aC, aD, aE =
		new("ScreenGui", { Name = "VisualProUI", ResetOnSpawn = false, DisplayOrder = 20 }, l),
		Q3_(9, 7, 20),
		Q3_(17, 14, 36),
		Q3_(32, 26, 62),
		Q3_(240, 242, 245),
		Q3_(165, 150, 215),
		Q3_(0, 165, 245),
		Q3_(120, 35, 90),
		Q3_(0, 230, 255),
		Q3_(145, 80, 255),
		Q3_(255, 60, 200)
	local UI = { list = {
		{ "bg", "พื้นหลังเมนู", Q3_(12, 10, 14) },
		{ "row", "การ์ดและแถว", Q3_(25, 21, 29) },
		{ "btn", "ปุ่ม", Q3_(45, 37, 50) },
		{ "on", "ปุ่มที่เปิดอยู่", Q3_(228, 38, 72) },
		{ "glow1", "ขอบเรืองแสง สี 1", Q3_(255, 52, 80) },
		{ "glow2", "ขอบเรืองแสง สี 2", Q3_(255, 168, 48) },
		{ "text", "ตัวอักษร", Q3_(246, 241, 238) },
	} }
	do
		if type(N.ui) ~= "table" then
			N.ui = {}
		end
		N.ui.colors = type(N.ui.colors) == "table" and N.ui.colors or {}
		N.ui.alpha = math.clamp(tonumber(N.ui.alpha) or 0.9, 0.1, 1)
		function UI.get(key)
			local saved = N.ui.colors[key]
			if saved then
				return Color3.fromHSV(saved[1], saved[2], saved[3])
			end
			for _, item in ipairs(UI.list) do
				if item[1] == key then
					return item[3]
				end
			end
		end
		function UI.load()
			av, ax, aA = UI.get("bg"), UI.get("row"), UI.get("on")
			aw = av:Lerp(ax, 0.4)
			aC, aE, ay = UI.get("glow1"), UI.get("glow2"), UI.get("text")
			UI.btn = UI.get("btn")
		end
		function UI.tag(object, role)
			object:SetAttribute("vpx", role)
			return object
		end
		-- recolor what is already on screen (used while dragging a slider)
		function UI.apply()
			UI.load()
			local colors = { bg = av, panel = aw, row = ax, btn = UI.btn, on = aA, bar = aC }
			for _, object in ipairs(au:GetDescendants()) do
				local role = object:GetAttribute("vpx")
				if role == "text" then
					object.TextColor3 = ay
				elseif role == "glow" then
					object.Color = Q8_(aC, aE)
				elseif role == "image" then
					object.ImageTransparency = 1 - 0.4 * N.ui.alpha
				end
				if object:IsA("TextButton") then
					object.TextColor3 = ay
				end
				if role and role ~= "text" and role ~= "glow" and role ~= "image" then
					object.BackgroundColor3 = colors[role]
					if (role == "bg" or role == "panel" or role == "row") and not object:IsA("TextButton") then
						object.BackgroundTransparency = 1 - N.ui.alpha
					end
				end
			end
		end
		UI.load()
	end
	local function grad(aF, aG, aH, aI)
		return new("UIGradient", { Color = Q8_(aG, aH), Rotation = aI or 90 }, aF)
	end
	local function round(aF, aG)
		new("UICorner", { CornerRadius = UDim.new(0, math.max(2, math.floor(aG * 0.7))) }, aF)
	end
	local function stroke(aF, aG, aH)
		local aI = new(
			"UIStroke",
			{ Color = aG or T, Thickness = 1, Transparency = aH or 0.7, ApplyStrokeMode = Enum.ApplyStrokeMode.Border },
			aF
		)
		if not aG then
			UI.tag(grad(aI, aC, aE, 35), "glow")
		end
		return aI
	end
	local function text(aF, aG, aH, aI, aJ, aK)
		local aL = new(
			"TextLabel",
			{
				Text = aG,
				TextSize = aH,
				Position = aI,
				Size = aJ,
				TextColor3 = ay,
				Font = Enum.Font.GothamBold,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			aF
		)
		UI.tag(aL, "text")
		for aM, aN in pairs(aK or {}) do
			aL[aM] = aN
			if aM == "TextColor3" then
				aL:SetAttribute("vpx", nil)
			end
		end
		return aL
	end
	local function button(aF, aG, aH, aI, aJ)
		local aK = new(
			"TextButton",
			{ Text = aG, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = ay, BackgroundColor3 = aH, AutoButtonColor = true },
			aF
		)
		for aL, aM in pairs(aJ or {}) do
			aK[aL] = aM
		end
		round(aK, 5)
		grad(aK, T, Q3_(225, 225, 232))
		local role = aH == aA and "on" or aH == UI.btn and "btn" or aH == ax and "row"
		if role then
			UI.tag(aK, role)
		end
		aK.Activated:Connect(aI)
		return aK
	end
	local aF, aG = 728, 420
	local aH = new(
		"Frame",
		{
			Size = Q4_(aF, aG),
			AnchorPoint = Q6_(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundColor3 = av,
			BackgroundTransparency = 1 - N.ui.alpha,
			Visible = false,
			Active = true,
		},
		au
	)
	UI.tag(aH, "bg")
	round(aH, 8)
	grad(aH, T, Q3_(200, 200, 215), 55)
	do
		local aI = stroke(aH, nil, 0)
		aI.Thickness = 1.5
		i:Create(
			aI:FindFirstChildOfClass("UIGradient"),
			TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
			{ Rotation = 395 }
		):Play()
	end
	local aI = new("UIScale", {}, aH)
	if ar ~= "" then
		round(
			new(
				"ImageLabel",
				{
					Image = ar,
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					ScaleType = Enum.ScaleType.Crop,
					ImageTransparency = 1 - 0.4 * N.ui.alpha,
					ZIndex = 0,
				},
				aH
			),
			8
		)
	end
	for _, object in ipairs(aH:GetChildren()) do
		if object:IsA("ImageLabel") then
			UI.tag(object, "image")
		end
	end
	local aJ = new("Frame", { Size = Q5_(1, 0, 0, 52), BackgroundTransparency = 1, Active = true }, aH)
	do
		local title = text(aJ, "VISUALPRO X", 24, Q4_(28, 9), Q4_(280, 28), { Font = Enum.Font.GothamBlack })
		title.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
		text(aJ, "Cosmetic Editor", 11, Q4_(29, 36), Q4_(200, 14), { Font = Enum.Font.Gotham, TextTransparency = 0.4 })
		-- two slanted blades beside the title, and a fading line under the header
		for n = 0, 1 do
			local blade = new("Frame", { Position = Q4_(11 + n * 7, 13), Size = Q4_(4, 34), Rotation = 14, BackgroundColor3 = T, BackgroundTransparency = n * 0.45, BorderSizePixel = 0 }, aJ)
			UI.tag(grad(blade, aC, aE, 90), "glow")
		end
		local line = new("Frame", { Position = Q4_(10, 53), Size = Q5_(1, -20, 0, 2), BackgroundColor3 = T, BorderSizePixel = 0 }, aJ)
		UI.tag(grad(line, aC, aE, 0), "glow")
		line:FindFirstChildOfClass("UIGradient").Transparency = NumberSequence.new(0, 1)
	end
	local aK = new("Frame", { Position = Q4_(10, 58), Size = Q4_(140, 352), BackgroundTransparency = 1 }, aH)
	new(
		"UIListLayout",
		{ Padding = UDim.new(0, 5), FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder },
		aK
	)
	local aL = new("Frame", { Position = Q4_(568, 58), Size = Q4_(150, 352), BackgroundColor3 = aw, BackgroundTransparency = 1 - N.ui.alpha }, aH)
	UI.tag(aL, "panel")
	round(aL, 7)
	stroke(aL)
	grad(aL, T, Q3_(150, 150, 165))
	local aM = new(
		"ViewportFrame",
		{
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Active = true,
			Ambient = Q3_(170, 170, 185),
			LightColor = T,
			LightDirection = Q0_(-0.4, -1, -0.6),
		},
		aL
	)
	text(
		aL,
		"PREVIEW  <  ลากเพื่อหมุน  >",
		11,
		Q5_(0, 0, 1, -18),
		Q5_(1, 0, 0, 16),
		{ TextColor3 = az, TextXAlignment = Enum.TextXAlignment.Center }
	)
	local aN = new(
		"ScrollingFrame",
		{
			Position = Q4_(158, 58),
			Size = Q4_(402, 352),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 4,
			CanvasSize = Q5_(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
		},
		aH
	)
	new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, aN)
	-- menu button in the Roblox top bar, after whatever buttons the game already put there
	local aO = (function()
		local gs = game:GetService("GuiService")
		local gui = Instance.new("ScreenGui")
		gui.Name = "VisualProXTopbar"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.ScreenInsets = Enum.ScreenInsets.None
		gui.DisplayOrder = 100
		gui.Parent = au.Parent
		au.Destroying:Connect(function()
			gui:Destroy()
		end)

		local button = Instance.new("ImageButton")
		button.Size = UDim2.fromOffset(44, 44)
		button.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
		button.BackgroundTransparency = 0.08
		button.BorderSizePixel = 0
		button.AutoButtonColor = true
		button.Image = ""
		button.Parent = gui
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = button

		local ok = pcall(function()
			local abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
			local bytes, acc, bits = {}, 0, 0
			for ch in ("iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAQAAABIkb+zAAAD90lEQVR42u2bbW6jMBCG35QexRI9ile9ClVzFEfKUajKURwpRzGa/YEBG2xsPtpNVuNIq7Yh9vuMh5nxkD0Rnnu8gAEYgAEYgAEYgAEYgAEYgAEYgAEYgAEYgAE2AihoVE+nXEJDAaCKulERnug1qAbVRGSIiEg9jXxFZFXXIG1ZDBHVTyPfWNV6BOj+qEk+tHhJ2pE/AXh8V6rIePKJdHcPTMcj7oP0TD0o7fJA6wWoFiW+UUM8TMgUUPhGOdMJ3F9wn11eAADeoaEeAEJAQePTUeaOO0hSeBj7b/0P3UmQGnSEhwSJ6JtOsKKKxK/7fJ0QT2RIgNxUtgyhfmkvBCkvO8V11YQ+Lccv/E0MQZUj3SQVVR0AkvKn1jgew5VO2XpED6CyP+RjHHNnjN6+ToUi9AAIJolclxKHpCezWoFwAaoNU/Sf2Jq3xVAFmA3r2vJ/nK7ehLC9fprXNWtWHOpmd0q9ccK+jhWbKvqda/nT1jsRtlT0O011rGXq7OPgdmedrHFsXMi5F2QyRYVmNkPgRhxAOjbSsw/nIqQikt4gfCpehu6BanaRmpzW8lD0bu+frqSp9nRpd6fdqU0gv0pSVK+wmlls0IhVzqOp9kqWsdwwIQDpbJmhmirPGQRJqiZ7ksiRG+3fyxaTSskvNwYjnWg8+Wh74mmHk88NwN05swkIlIkTVIsCH7gGz1Y6cKaaf76ZrIhhzXZQ+DZcE8kCZmOcXroPtkd/V88kXLvN3at3Lu5Z/VfOaFFCBruZyNiB+aqunrnSgzJxOh9IOmLM0qXfXj9n2nh5FNbac/sfMXuLc/z5wB1nFIcsM3eifAdaDhDnSSMo0rg2BzuR2O2akbL9dUZ5BaDsPhQRO+TYUkx+K5zwjJXz9u+EwnP0lOqm9fHlhkq9IpSqRItEO++G14yc+/KO2v5iXZZWSacQ2fGt6/9VkaJlsTt4omU3EJDWHe42Kze2X/mevN3+oBl+18kMfsPZzi0hvDWbQP824UKpJsjaok5kNs42tAdeVz0XlJBJS4Zv4yIjd3Rt/RsaNF4Ftjhes4RUXhnXZsZzEYlISxBAiRKfuFl3bY4AGP29kx4PdUuWHrFzrixRApB4O+JJ/TW5aGvLrSLT0oV1maWdaIG0/fMAGlwWFuyTzBc+cMEto+LprmwXIVoU+PKrnn1RqAqcE8afxzgtbMT3q0bpPPGRs6cvfrVv1vX69obPUJLRs7JXRnoWInJI1flffDit+k9AEtIe8jrXCicZAQ2gwGVwgflfYrNmxp49iSxvt2hibf1TX2T4qYdF9URutbL5i59xIf7GFgMwAAMwAAMwAAMwAAMwAAMwAAMwAAMwwP8C8BcTIqVm8Ia7ogAAAABJRU5ErkJggg=="):gmatch("[^=]") do
				acc = acc * 64 + abc:find(ch, 1, true) - 1
				bits += 6
				if bits >= 8 then
					bits -= 8
					table.insert(bytes, string.char(math.floor(acc / 2 ^ bits)))
					acc %= 2 ^ bits
				end
			end
			writefile("VisualProX_wing.png", table.concat(bytes))
			local icon = Instance.new("ImageLabel")
			icon.AnchorPoint = Vector2.new(0.5, 0.5)
			icon.Position = UDim2.fromScale(0.5, 0.5)
			icon.Size = UDim2.fromOffset(30, 30)
			icon.BackgroundTransparency = 1
			icon.Image = getcustomasset("VisualProX_wing.png")
			icon.Parent = button
		end)
		if not ok then
			local label = Instance.new("TextLabel")
			label.Size = UDim2.fromScale(1, 1)
			label.BackgroundTransparency = 1
			label.Font = Enum.Font.GothamBlack
			label.TextSize = 16
			label.TextColor3 = Color3.new(1, 1, 1)
			label.Text = "VP"
			label.Parent = button
		end

		local function shown(item)
			local node = item
			while node do
				if node:IsA("GuiObject") and not node.Visible then
					return false
				end
				if node:IsA("LayerCollector") then
					return node.Enabled
				end
				node = node.Parent
			end
			return false
		end
		local function draws(item)
			if item:IsA("ImageLabel") or item:IsA("ImageButton") then
				if item.Image ~= "" and item.ImageTransparency < 0.9 then
					return true
				end
			elseif item:IsA("TextLabel") or item:IsA("TextButton") then
				if item.Text ~= "" and item.TextTransparency < 0.9 then
					return true
				end
			end
			return item.BackgroundTransparency < 0.9
		end
		local items, scans, scannedAt = {}, 0, -100
		local function place()
			local inset = gs.TopbarInset
			if inset.Height <= 0 then
				return
			end
			local origin = gui.AbsolutePosition
			local width = gui.AbsoluteSize.X
			local function band(item)
				local middle = item.AbsolutePosition.Y - origin.Y + item.AbsoluteSize.Y / 2
				return middle >= inset.Min.Y and middle <= inset.Max.Y
			end
			if os.clock() - scannedAt >= (scans < 4 and 4 or 20) then
				scans += 1
				scannedAt = os.clock()
				items = {}
				local roots = {}
				pcall(function()
					table.insert(roots, game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui"))
				end)
				pcall(function()
					table.insert(roots, game:GetService("CoreGui"))
				end)
				pcall(function()
					if gethui() ~= game:GetService("CoreGui") then
						table.insert(roots, gethui())
					end
				end)
				for _, root in ipairs(roots) do
					pcall(function()
						for _, item in ipairs(root:GetDescendants()) do
							if item:IsA("GuiObject") and not item:IsDescendantOf(gui) and band(item) then
								table.insert(items, item)
							end
						end
					end)
				end
			end
			local found = {}
			for _, item in ipairs(items) do
				pcall(function()
					local size = item.AbsoluteSize
					local pos = item.AbsolutePosition - origin
					local centred = math.abs(pos.X + size.X / 2 - width / 2) < 12
					if size.X >= 16 and size.X <= 200 and size.Y >= 16 and size.Y <= 64 and not centred
						and item:IsDescendantOf(game) and band(item) and shown(item) and draws(item) then
						table.insert(found, { pos.X, pos.X + size.X, pos.Y + size.Y / 2, size.X, size.Y })
					end
				end)
			end
			table.sort(found, function(x, y)
				return x[1] < y[1]
			end)
			local edge = inset.Min.X
			-- copy the height and size of the last round button in the row
			local centre, side = inset.Max.Y - 24, 44
			for _, span in ipairs(found) do
				if span[1] <= edge + 40 and span[2] > edge then
					edge = span[2]
				end
				local round = math.abs(span[4] - span[5]) <= 4 and span[5] >= 36 and span[5] <= 52
				if round and span[1] <= edge + 40 then
					centre, side = span[3], span[5]
				end
			end
			button.Size = UDim2.fromOffset(side, side)
			button.Position = UDim2.fromOffset(math.min(edge + 8, width - side - 8), math.floor(centre - side / 2 + 0.5))
		end
		task.spawn(function()
			while gui.Parent do
				pcall(place)
				task.wait(1.5)
			end
		end)
		return button
	end)()
	local aQ = 1
	local function fit()
		local aR = workspace.CurrentCamera.ViewportSize
		local aS, aT, aU = math.min(aR.X, aR.Y), 0.66, 1.4
		if h.TouchEnabled and aS < 600 then
			aT, aU = 0.88, 1.1
		elseif h.TouchEnabled then
			aT, aU = 0.75, 1.5
		end
		local aV = math.min(aR.X * 0.94 / aF, aR.Y * aT / aG, aU)
		aQ = math.min(aV * (N.uiSize or 1), aR.X * 0.98 / aF, aR.Y * 0.95 / aG)
		aI.Scale = aQ
	end
	fit()
	hook(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fit)
	local aR, aS = false, nil
	local function setOpen(aT)
		aR = aT
		if aS then
			aS:Cancel()
		end
		if aT then
			fit()
			aH.Visible = true
			aI.Scale = aQ * 0.6
			UI.fade()
		end
		aS = i:Create(
			aI,
			TweenInfo.new(
				aT and 0.32 or 0.18,
				aT and Enum.EasingStyle.Back or Enum.EasingStyle.Quad,
				aT and Enum.EasingDirection.Out or Enum.EasingDirection.In
			),
			{ Scale = aT and aQ or aQ * 0.6 }
		)
		aS.Completed:Connect(function(aU)
			if aU == Enum.PlaybackState.Completed and not aR then
				aH.Visible = false
			end
		end)
		aS:Play()
	end
	-- layout, fade and loading screen
	do
		local veil = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Q3_(12, 10, 14), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 50 }, aH)
		round(veil, 8)
		function UI.fade()
			veil.BackgroundTransparency = 0
			i:Create(veil, TweenInfo.new(0.35), { BackgroundTransparency = 1 }):Play()
			aK.Position = Q4_(-150, 58)
			i:Create(aK, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = Q4_(10, 58) }):Play()
		end
		function UI.layout(home)
			UI.wide = home
			aL.Position = home and Q4_(158, 58) or Q4_(568, 58)
			aL.Size = home and Q4_(560, 246) or Q4_(150, 352)
			aN.Position = home and Q4_(158, 310) or Q4_(158, 58)
			aN.Size = home and Q4_(560, 100) or Q4_(402, 352)
		end
		-- cards pop in one after another
		function UI.cascade()
			local n = 0
			for _, holder in ipairs(aN:GetChildren()) do
				if holder:FindFirstChildOfClass("UIGridLayout") then
					for _, item in ipairs(holder:GetChildren()) do
						if item:IsA("Frame") then
							local scale = new("UIScale", { Scale = 0 }, item)
							n += 1
							task.delay(math.min(n, 12) * 0.04, function()
								if scale.Parent then
									i:Create(scale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
								end
							end)
						end
					end
				end
			end
		end
		function UI.splash(done)
			local box = new("Frame", { Size = Q4_(360, 270), AnchorPoint = Q6_(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Q3_(12, 10, 14), BackgroundTransparency = 0.08, ZIndex = 100 }, au)
			round(box, 8)
			stroke(box, nil, 0.2)
			local center = { TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 102 }
			local function label(value, size, y, height, font)
				local item = text(box, value, size, Q4_(0, y), Q5_(1, 0, 0, height), center)
				item.Font = font
				return item
			end
			grad(label("V", 82, 30, 84, Enum.Font.GothamBlack), Q3_(255, 190, 80), Q3_(235, 35, 75), 70)
			label("VISUALPRO X", 28, 120, 32, Enum.Font.GothamBlack)
			label("Cosmetic Editor", 13, 154, 18, Enum.Font.Gotham).TextTransparency = 0.35
			local track = new("Frame", { Position = Q4_(80, 208), Size = Q4_(200, 6), BackgroundColor3 = Q3_(50, 34, 42), BorderSizePixel = 0, ZIndex = 101 }, box)
			local fill = new("Frame", { Size = Q5_(0, 0, 1, 0), BackgroundColor3 = Q3_(255, 70, 80), BorderSizePixel = 0, ZIndex = 102 }, track)
			round(track, 3)
			round(fill, 3)
			label("Loading...", 12, 228, 18, Enum.Font.GothamBold)
			local dots = {}
			for n = 1, 36 do
				local size = n % 9 == 0 and 7 or 3
				dots[n] = new("Frame", { Size = Q4_(size, size), AnchorPoint = Q6_(0.5, 0.5), BackgroundColor3 = Q3_(255, 150, 70), BorderSizePixel = 0, ZIndex = 101 }, box)
				round(dots[n], 4)
			end
			local spin
			spin = f.RenderStepped:Connect(function()
				if not box.Parent then
					spin:Disconnect()
					return
				end
				for n, dot in ipairs(dots) do
					local angle = os.clock() * 1.4 + n / 36 * U
					local x, y = math.cos(angle) * 158, math.sin(angle) * 36
					dot.Position = Q4_(180 + x, 112 + y - x * 0.14)
					dot.BackgroundTransparency = 0.55 - math.sin(angle) * 0.45
				end
			end)
			table.insert(b, spin)
			i:Create(fill, TweenInfo.new(2.2, Enum.EasingStyle.Sine), { Size = Q5_(1, 0, 1, 0) }):Play()
			task.delay(2.4, function()
				if box.Parent then
					box:Destroy()
					done()
				end
			end)
		end
	end
	UI.potato = (function()
		local active, saved, conns, run = false, {}, {}, 0
		local mine = { VisualProFX = true, VisualProSky = true, VisualProTracer = true }
		local function set(o, k, v)
			pcall(function()
				local old = o[k]
				if old == v then return end
				saved[o] = saved[o] or {}
				if saved[o][k] == nil then saved[o][k] = { old } end
				o[k] = v
			end)
		end
		local function strip(o)
			if mine[o.Name] then return end
			local root = o
			while root and root.Parent ~= workspace and root.Parent ~= game do root = root.Parent end
			if root and mine[root.Name] then return end
			local person = root and root:IsA("Model") and root:FindFirstChildOfClass("Humanoid")
			if o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") then
				set(o, "Enabled", false)
				set(o, "Transparency", NumberSequence.new(1))
			elseif o:IsA("Smoke") or o:IsA("Fire") or o:IsA("Sparkles") or o:IsA("PostEffect") or o:IsA("Clouds") then
				set(o, "Enabled", false)
			elseif o:IsA("Explosion") then
				set(o, "Visible", false)
			elseif o:IsA("Atmosphere") then
				set(o, "Density", 0)
				set(o, "Haze", 0)
				set(o, "Glare", 0)
			elseif person then
				return
			elseif o:IsA("Decal") then
				set(o, "Transparency", 1)
			elseif o:IsA("SurfaceAppearance") then
				set(o, "Parent", nil)
			elseif o:IsA("SpecialMesh") then
				set(o, "TextureId", "")
			elseif o:IsA("BasePart") and not o:IsA("Terrain") then
				set(o, "Material", Enum.Material.SmoothPlastic)
				set(o, "Reflectance", 0)
				set(o, "CastShadow", false)
				if o:IsA("MeshPart") then set(o, "TextureID", "") end
			end
		end
		return function(on)
			if on == active then return end
			active, run = on, run + 1
			local id, light = run, game:GetService("Lighting")
			if on then
				set(light, "GlobalShadows", false)
				set(light, "FogEnd", 100000)
				set(light, "EnvironmentSpecularScale", 0)
				set(workspace.Terrain, "WaterWaveSize", 0)
				set(workspace.Terrain, "WaterReflectance", 0)
				if sethiddenproperty then pcall(sethiddenproperty, workspace.Terrain, "Decoration", false) end
				for _, root in ipairs({ workspace, light }) do
					table.insert(conns, root.DescendantAdded:Connect(function(o)
						task.defer(function()
							if active then strip(o) end
						end)
					end))
					task.spawn(function()
						for i, o in ipairs(root:GetDescendants()) do
							if run ~= id then return end
							strip(o)
							if i % 600 == 0 then task.wait() end
						end
					end)
				end
			else
				for _, c in ipairs(conns) do c:Disconnect() end
				table.clear(conns)
				for o, props in pairs(saved) do
					for k, v in pairs(props) do
						pcall(function() o[k] = v[1] end)
					end
				end
				table.clear(saved)
				if sethiddenproperty then pcall(sethiddenproperty, workspace.Terrain, "Decoration", true) end
				aq.sky(p.Skybox)
			end
		end
	end)()
	local aT = {}
	do
		local aU, aV, aW, aX = 10, nil, nil, nil
		local function character()
			local aY = j.Character
			if not aY then
				return
			end
			return aY,
				aY:FindFirstChildOfClass("Humanoid"),
				aY:FindFirstChild("HumanoidRootPart"),
				aY:FindFirstChild("Head")
		end
		local function unlockShift()
			if not aW then
				return
			end
			aW = false
			if aX and aX.Parent then
				aX.AutoRotate = true
				aX.CameraOffset = Q9_
			end
			aX = nil
			h.MouseBehavior = Enum.MouseBehavior.Default
		end
		local function isArm(aY)
			local aZ = aY.Name:lower()
			for a_, a0 in ipairs({ "handle", "handguard", "firearm", "armor", "charm" }) do
				aZ = aZ:gsub(a0, "")
			end
			return aZ:find("arm") or aZ:find("hand") or aZ:find("sleeve") or aZ:find("glove")
		end
		aT.isArm = isArm
		local aY = setmetatable({}, { __mode = "k" })
		local lists = {}
		local function cached(key, owner, build)
			local entry = lists[key]
			if not entry or entry.owner ~= owner or os.clock() - entry.at > 0.25 then
				entry = { owner = owner, at = os.clock(), parts = build() }
				lists[key] = entry
			end
			return entry.parts
		end
		local function hidePart(aZ)
			if aY[aZ] and aZ.LocalTransparencyModifier == 1 and aZ.Transparency == 1 then
				return
			end
			pcall(function()
				if aY[aZ] == nil then
					aY[aZ] = { aZ.LocalTransparencyModifier, aZ.Transparency }
				end
				aZ.LocalTransparencyModifier = 1
				aZ.Transparency = 1
			end)
		end
		local function hideArms(aZ, a_)
			for _, part in ipairs(cached("arms", a_, function()
			local list = {}
			local a0 = { aZ }
			for a1, a2 in ipairs(workspace:GetChildren()) do
				local a3 = a2.Name:lower()
				if a2 ~= aZ and a2 ~= a_ and (a3:find("viewmodel") or a3 == "arms") then
					table.insert(a0, a2)
				end
			end
			for a1, a2 in ipairs(a0) do
				for a3, a4 in ipairs(a2:GetDescendants()) do
					if a4:IsA("BasePart") or a4:IsA("Decal") then
						table.insert(list, a4)
					end
				end
			end
			return list
			end)) do
				hidePart(part)
			end
		end
		local function showArms()
			for aZ, a_ in pairs(aY) do
				pcall(function()
					aZ.LocalTransparencyModifier = a_[1]
					aZ.Transparency = a_[2]
				end)
			end
			table.clear(aY)
		end
		local function hideFirstPersonArms(aZ, a_)
			for _, part in ipairs(cached("fps", a_, function()
			local list = {}
			local a0 = { aZ }
			if a_ then
				table.insert(a0, a_)
			end
			for a1, a2 in ipairs(workspace:GetChildren()) do
				local a3 = a2.Name:lower()
				if a2 ~= aZ and a2 ~= a_ and (a3:find("viewmodel") or a3 == "arms") then
					table.insert(a0, a2)
				end
			end
			for a1, a2 in ipairs(a0) do
				for a3, a4 in ipairs(a2:GetDescendants()) do
					if a4:IsA("BasePart") or a4:IsA("Decal") then
						local a5 = a4
						while a5 and a5 ~= a2 do
							if isArm(a5) then
								table.insert(list, a4)
								break
							end
							a5 = a5.Parent
						end
					end
				end
			end
			return list
			end)) do
				hidePart(part)
			end
		end
		local function restoreCamera()
			showArms()
			if not aV then
				return
			end
			pcall(function()
				j.CameraMinZoomDistance = aV.min
				j.CameraMaxZoomDistance = aV.max
				j.CameraMode = aV.mode
			end)
			aV = nil
		end
		local aZ, a_
		function aT.toggle(a0)
			o[a0] = not o[a0]
			aq.play(o[a0] and "on" or "off")
			writeStore()
		end
		local function floating(a0, a1, a2)
			local a3 = button(au, a0, ax, function()
				aT.toggle(a1)
			end, { Size = Q4_(44, 44), Position = Q5_(0, 12, 0.35, a2) })
			a3:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
			stroke(a3, nil, 0.1)
			return a3
		end
		aZ = floating("SL", "ShiftLock", 54)
		a_ = floating("3P", "ThirdPerson", 108)
		aT.pt = floating("PT", "Potato", 162)
		f:BindToRenderStep("VisualProXCam", Enum.RenderPriority.Last.Value, function()
			aZ.BackgroundColor3 = o.ShiftLock and aA or ax
			a_.BackgroundColor3 = o.ThirdPerson and aA or ax
			aZ.Visible = o.ShowSL
			a_.Visible = o.Show3P
			aT.pt.Visible = o.ShowPT
			local a0, a1, a2, a3, a4 = workspace.CurrentCamera, character()
			UI.potato(o.Potato == true)
			aT.pt.BackgroundColor3 = o.Potato and aA or ax
			if o.ThirdPerson then
				if not aV then
					aV = { mode = j.CameraMode, min = j.CameraMinZoomDistance, max = j.CameraMaxZoomDistance }
				end
				pcall(function()
					j.CameraMode = Enum.CameraMode.Classic
					j.CameraMaxZoomDistance = math.max(aV.max, aU)
					j.CameraMinZoomDistance = aU
				end)
				if a1 and a4 then
					hideArms(a0, a1)
					if (a0.CFrame.Position - a4.Position).Magnitude < 4 then
						local a5 = RaycastParams.new()
						a5.FilterType = Enum.RaycastFilterType.Exclude
						a5.FilterDescendantsInstances = { a1, a0 }
						local a6 = -a0.CFrame.LookVector * aU
						local a7 = workspace:Raycast(a4.Position, a6, a5)
						local a8 = a7 and math.max(1, (a7.Position - a4.Position).Magnitude - 0.5) or aU
						a0.CFrame = a0.CFrame.Rotation + a4.Position - a0.CFrame.LookVector * a8
					end
					for a5, a6 in ipairs(cached("body", a1, function()
						local list = {}
						for _, x in ipairs(a1:GetDescendants()) do
							if x:IsA("BasePart") or x:IsA("Decal") then
								table.insert(list, x)
							end
						end
						return list
					end)) do
						a6.LocalTransparencyModifier = 0
					end
				end
			else
				if aV then
					restoreCamera()
					aT.fpsHidden = false
				end
				local a5 = aT.fpsHidden and 2.5 or 1.5
				if o.HideArms and a4 and (a0.CFrame.Position - a4.Position).Magnitude < a5 then
					hideFirstPersonArms(a0, a1)
					aT.fpsHidden = true
				elseif aT.fpsHidden then
					showArms()
					aT.fpsHidden = false
				end
			end
			if o.ShiftLock and a2 and a3 and a2.Health > 0 and not a2.Sit then
				aW, aX = true, a2
				a2.AutoRotate = false
				local a5 = a4 and (a0.CFrame.Position - a4.Position).Magnitude < 3
				a2.CameraOffset = a5 and Q9_ or Q0_(1.75, 0, 0)
				if not h.TouchEnabled then
					h.MouseBehavior = aR and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
				end
				local a6 = a0.CFrame.LookVector
				local a7 = Q0_(a6.X, 0, a6.Z)
				if a7.Magnitude > 0.01 then
					a3.CFrame = Q11_(a3.Position, a3.Position + a7)
				end
			else
				unlockShift()
			end
			-- Korblox leg is our own part, so Roblox does not hide it in first person
			if ag then
				local near = a4 and not o.ThirdPerson
					and ((a0.CFrame.Position - a4.Position).Magnitude < 3 or a4.LocalTransparencyModifier > 0.6)
				local hidden = 0
				if near then
					-- show the leg in first person only when the game shows the other leg
					local left = a1 and (a1:FindFirstChild("Left Leg") or a1:FindFirstChild("LeftUpperLeg"))
					hidden = (left and left.Transparency < 1) and left.LocalTransparencyModifier or 1
				end
				ag.LocalTransparencyModifier = hidden
			end
		end)
		function aT.stop()
			f:UnbindFromRenderStep("VisualProXCam")
			unlockShift()
			restoreCamera()
		end
	end
	local aU = {}
	do
		p.Skin = p.Skin or "Neon"
		aa.Skin = { h = 0.78, s = 0.7, v = 1 }
		local aV, aW, aX, aY =
			{
				Neon = { Enum.Material.Neon, 0 },
				Gold = { Enum.Material.Metal, 0.35, Q3_(255, 190, 40) },
				Chrome = { Enum.Material.Metal, 0.7, Q3_(220, 225, 235) },
				Ghost = { Enum.Material.ForceField, 0 },
				Glass = { Enum.Material.Glass, 0.3 },
			},
			{},
			{},
			0
		aU.styles = aV
		local function set(aZ, a_, a0)
			pcall(function()
				if aZ[a_] == a0 then
					return
				end
				aX[aZ] = aX[aZ] or {}
				if aX[aZ][a_] == nil then
					aX[aZ][a_] = aZ[a_]
				end
				aZ[a_] = a0
			end)
		end
		function aU.restore()
			for aZ, a_ in pairs(aX) do
				for a0, a1 in pairs(a_) do
					pcall(function()
						aZ[a0] = a1
					end)
				end
			end
			for aZ, a_ in pairs(aW) do
				pcall(function()
					aZ.Parent = a_
				end)
			end
			table.clear(aX)
			table.clear(aW)
		end
		local aZ = aT.isArm
		local bodyNames = {}
		for name in ("head torso uppertorso lowertorso humanoidrootpart rootpart fakecamera leftarm rightarm leftleg rightleg "
			.. "leftupperarm leftlowerarm lefthand rightupperarm rightlowerarm righthand "
			.. "leftupperleg leftlowerleg leftfoot rightupperleg rightlowerleg rightfoot"):gmatch("%S+") do
			bodyNames[name] = true
		end
		local function isBody(part, root)
			if bodyNames[part.Name:lower():gsub("[%s_]", "")] or aZ(part) then
				return true
			end
			local node = part.Parent
			while node and node ~= root do
				if node:IsA("Accoutrement") then
					return true
				end
				if node:IsA("Model") or node:IsA("Folder") then
					if node:FindFirstChildOfClass("Humanoid") or aZ(node) then
						return true
					end
				end
				node = node.Parent
			end
			return false
		end
		local function apply(a_)
			local a0 = aV[p.Skin] or aV.Neon
			local a1 = a0[3] or tint(0, "Skin")
			for a2, a3 in ipairs(a_:GetDescendants()) do
				if a3:IsA("BasePart") and a3.Transparency < 1 and not isBody(a3, a_) then
					set(a3, "Material", a0[1])
					set(a3, "Reflectance", a0[2])
					set(a3, "Color", a1)
					if a3:IsA("MeshPart") then
						set(a3, "TextureID", "")
					end
					if a3:IsA("UnionOperation") then
						set(a3, "UsePartColor", true)
					end
				elseif a3:IsA("SpecialMesh") and not isBody(a3.Parent, a_) then
					set(a3, "TextureId", "")
				elseif a3:IsA("SurfaceAppearance") and not isBody(a3.Parent, a_) then
					aW[a3] = a3.Parent
					a3.Parent = nil
				end
			end
		end
		hook(f.Heartbeat, function(a_)
			aY += a_
			if aY < 0.35 then
				return
			end
			aY = 0
			if not o.Skin then
				if next(aX) or next(aW) then
					aU.restore()
				end
				return
			end
			local a0, a1 = workspace.CurrentCamera, j.Character
			for a2, a3 in ipairs(a0:GetChildren()) do
				if a3:IsA("Model") then
					apply(a3)
				end
			end
			for a2, a3 in ipairs(workspace:GetChildren()) do
				local a4 = a3.Name:lower()
				if a3 ~= a0 and a3 ~= a1 and (a4:find("viewmodel") or a4 == "arms") then
					apply(a3)
				end
			end
			if a1 then
				for a2, a3 in ipairs(a1:GetChildren()) do
					if a3:IsA("Tool") then
						apply(a3)
					end
				end
			end
		end)
	end
	local aV
	button(aJ, "X", aB, function()
		setOpen(false)
	end, { Size = Q4_(28, 24), Position = Q5_(1, -38, 0, 14) })
	button(aJ, "ขนาด", ax, function()
		local aW = N.uiSize or 1
		N.uiSize = aW >= 1.15 and 0.85 or aW + 0.15
		fit()
		writeStore()
	end, { Size = Q4_(56, 24), Position = Q5_(1, -100, 0, 14) })
	local aW, aX, aY, aZ, a_, a0, a1, a2, a3, a4 = "โมเดล", nil, "", nil, nil, nil, nil, nil, false, 0
	button(aJ, "⚙", ax, function()
		aW, aX = "เซฟ", nil
		aV()
	end, { Size = Q4_(28, 24), Position = Q5_(1, -134, 0, 14) })
	local function row(a5, a6)
		a4 += 1
		local a7 = new(
			"Frame",
			{ Size = Q5_(1, -8, 0, a6 or 46), BackgroundColor3 = ax, BackgroundTransparency = 1 - N.ui.alpha, LayoutOrder = a4 },
			aN
		)
		round(a7, 6)
		stroke(a7, T, 0.9)
		UI.tag(a7, "row")
				round(UI.tag(new("Frame", { Size = Q5_(0, 3, 0, 14), Position = Q4_(5, a6 and 6 or 16), BackgroundColor3 = aC }, a7), "bar"), 2)
		text(a7, a5, 13, Q4_(16, 0), Q5_(1, -24, 0, a6 and 26 or 46), { Font = Enum.Font.GothamMedium })
		return a7
	end
	local function pill(a5, a6, a7, a8, a9, ba)
		return button(
			a5,
			a6,
			ba and aA or UI.btn,
			a9,
			{ Size = Q4_(a7, 26), AnchorPoint = Q6_(1, 0.5), Position = Q5_(1, -a8, 0.5, 0) }
		)
	end
	local function switch(a5, a6, a7, a8)
		local a9 = button(a5, "", a6 and aA or Q3_(80, 70, 105), function()
			aq.play(a6 and "off" or "on")
			a8()
			aV()
		end, { Size = Q4_(46, 24), AnchorPoint = Q6_(1, 0.5), Position = Q5_(1, -a7, 0.5, 0) })
		a9:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
		stroke(a9, a6 and aC or aD, 0.2)
		round(
			new(
				"Frame",
				{ Size = Q4_(18, 18), Position = Q5_(a6 and 1 or 0, a6 and -21 or 3, 0, 3), BackgroundColor3 = T },
				a9
			),
			11
		)
		return a9
	end
	local function grid(a5)
		a4 += 1
		local a6 = new(
			"Frame",
			{ Size = Q5_(1, -8, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = a4 },
			aN
		)
		new(
			"UIGridLayout",
			{ CellSize = Q4_(126, a5), CellPadding = Q4_(6, 6), SortOrder = Enum.SortOrder.LayoutOrder },
			a6
		)
		return a6
	end
	local function card(a5, a6, a7)
		local a8 = new("Frame", { BackgroundColor3 = ax, BackgroundTransparency = 1 - N.ui.alpha, LayoutOrder = a7 }, a5)
		UI.tag(a8, "row")
		round(a8, 7)
		stroke(a8)
		grad(a8, T, Q3_(150, 150, 170))
		text(a8, a6, 13, Q4_(0, 8), Q5_(1, 0, 0, 18), { TextXAlignment = Enum.TextXAlignment.Center })
		return a8
	end
	local function colorRow(a5, a6)
		pill(row("สี" .. a6), "ปรับสี", 74, 10, function()
			aX, aY = a5, a6
			aV()
		end)
	end
	local function recolor()
		for a5, a6 in ipairs(A) do
			paint(a6)
		end
	end
	-- one clearly visible colour bar; returns its gradient so it can be refreshed
	local function bar(title, value, sequence, changed)
		local holder = row(title, 58)
		local track = new(
			"TextButton",
			{ Text = "", AutoButtonColor = false, BackgroundColor3 = T, Position = Q4_(18, 27), Size = Q5_(1, -36, 0, 22) },
			holder
		)
		round(track, 6)
		new("UIStroke", { Color = T, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, track)
		local gradient = new("UIGradient", { Color = sequence }, track)
		local knob = new("Frame", {
			AnchorPoint = Q6_(0.5, 0.5),
			Position = UDim2.fromScale(value, 0.5),
			Size = Q4_(10, 30),
			BackgroundColor3 = T,
		}, track)
		round(knob, 3)
		new("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 2 }, knob)
		local function move(input)
			local at = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
			knob.Position = UDim2.fromScale(at, 0.5)
			changed(at)
		end
		track.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				a_ = move
				aN.ScrollingEnabled = false
				move(input)
			end
		end)
		return gradient
	end
	local function colorBars(hsv, changed)
		local swatchRow = row("สีที่เลือก", 40)
		local swatch = new(
			"Frame",
			{ AnchorPoint = Q6_(1, 0.5), Position = Q5_(1, -12, 0.5, 0), Size = Q4_(110, 26) },
			swatchRow
		)
		round(swatch, 5)
		new("UIStroke", { Color = T, Thickness = 2 }, swatch)
		local saturation, brightness
		local function refresh()
			local h, sat, val = hsv[1], hsv[2], hsv[3]
			swatch.BackgroundColor3 = Color3.fromHSV(h, sat, val)
			saturation.Color = Q8_(Color3.fromHSV(h, 0, val), Color3.fromHSV(h, 1, val))
			brightness.Color = Q8_(Color3.fromHSV(h, sat, 0), Color3.fromHSV(h, sat, 1))
		end
		local hues = {}
		for i = 0, 6 do
			hues[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))
		end
		local function set(index)
			return function(value)
				hsv[index] = value
				refresh()
				changed()
			end
		end
		bar("เฉดสี", hsv[1], ColorSequence.new(hues), set(1))
		saturation = bar("ความสด", hsv[2], Q8_(T, T), set(2))
		brightness = bar("ความสว่าง", hsv[3], Q8_(T, T), set(3))
		refresh()
	end
	local function colorEditor()
		local key = aX
		local uiKey = string.match(key, "^ui:(.+)$")
		local current = uiKey == nil and colorOf(key) or nil
		local hsv
		if uiKey then
			hsv = { UI.get(uiKey):ToHSV() }
		elseif current then
			hsv = { current.h, current.s, current.v }
		else
			hsv = { m:ToHSV() }
		end
		local rainbow = current ~= nil and current.rb == true
		pill(row("สี" .. aY), "‹ กลับ", 74, 10, function()
			aX = nil
			aV()
		end)
		colorBars(hsv, function()
			if uiKey then
				N.ui.colors[uiKey] = { hsv[1], hsv[2], hsv[3] }
				UI.apply()
			else
				D[key] = { h = hsv[1], s = hsv[2], v = hsv[3], rb = rainbow }
				recolor()
			end
		end)
		if not uiKey then
			switch(row("สายรุ้ง"), rainbow, 10, function()
				D[key] = { h = hsv[1], s = hsv[2], v = hsv[3], rb = not rainbow }
				recolor()
			end)
		end
		pill(row("คืนสีเริ่มต้น"), "รีเซ็ต", 74, 10, function()
			if uiKey then
				N.ui.colors[uiKey] = nil
				UI.apply()
			else
				D[key] = nil
				recolor()
			end
			aV()
		end)
	end
	local function drawBeam(world, part, beam)
		local alpha = beam.Transparency.Keypoints[1].Value
		if alpha >= 0.95 then
			return
		end
		local first = part.CFrame * beam.Attachment0.CFrame
		local last = part.CFrame * beam.Attachment1.CFrame
		local p0, p3 = first.Position, last.Position
		local p1 = p0 + first.RightVector * beam.CurveSize0
		local p2 = p3 - last.RightVector * beam.CurveSize1
		local steps = (beam.CurveSize0 == 0 and beam.CurveSize1 == 0) and 1 or 6
		local previous = p0
		for i = 1, steps do
			local u = i / steps
			local v = 1 - u
			local point = p0 * (v * v * v) + p1 * (3 * v * v * u) + p2 * (3 * v * u * u) + p3 * (u * u * u)
			local length = (point - previous).Magnitude
			if length > 0.01 then
				local width = math.clamp(beam.Width0, 0.1, 0.35)
				new("Part", {
					Size = Q0_(width, width, length),
					CFrame = Q11_((previous + point) / 2, point),
					Color = beam.Color.Keypoints[1].Value,
					Transparency = alpha * 0.6,
					Material = Enum.Material.Neon,
					Anchored = true,
				}, world)
			end
			previous = point
		end
	end
	local a5 = {}
	local function buildThumb(a6, a7, a8)
		local a9 = tint(0, a7)
		local ba = table.concat({ a7, tostring(a8), tostring(a9), tostring(tint(0, "WingEdge")), tostring(tint(0, "AuraFx")), tostring(q), p.WingStyle }, "/")
		local bb = a5[ba]
		if not bb then
			local bc, bd, be, bf, bg, bh, bi, bj = new("WorldModel", {}), r, z, A, W, p.WingStyle, p.HaloStyle, {}
			local oldAura, oldFx, oldTime, oldFloor = p.Aura, p.WingFx, B, t
			local oldAuraColor, oldFxColor = aa.Aura, aa.WingFx
			r, z, A = bc, bj, {}
			local bk, bl = pcall(function()
				if a7 == "Wings" then
					p.WingStyle = a8 or bh
					ac()
				elseif a7 == "Halo" then
					p.HaloStyle = a8 or bi
					_()
				elseif a7 == "Crown" then
					X()
				elseif a7 == "Orbs" then
					ad()
				elseif a7 == "Aura" then
					p.Aura, B, t = a8, 0.3, -3
					ae()
				elseif a7 == "WingFx" then
					p.WingFx, B = a8, 0.3
					ac()
					ab()
				end
			end)
			r, z, A, W = bd, be, bf, bg
			p.WingStyle, p.HaloStyle = bh, bi
			p.Aura, p.WingFx, aa.Aura, aa.WingFx = oldAura, oldFx, oldAuraColor, oldFxColor
			if a7 == "Aura" then
				-- ViewportFrame cannot draw beams, so rebuild them from thin parts
				B = 0.3
				for _, item in ipairs(bj) do
					local ok, frame = pcall(item.cf)
					if ok then
						item.p.CFrame = frame
					end
				end
				for _, item in ipairs(bj) do
					for _, child in ipairs(item.p:GetChildren()) do
						if child:IsA("Beam") then
							drawBeam(bc, item.p, child)
						end
					end
				end
			end
			B, t = oldTime, oldFloor
			if not bk then
				warn("VisualProX preview: " .. tostring(bl))
			end
			local bm, bn
			for bo, bp in ipairs(bj) do
				local bq, br = pcall(bp.cf)
				if a7 == "WingFx" and bp.group == "Wings" and bp.alpha >= 1 and bq then
					bp.alpha = 0
					bp.p.Transparency, bp.p.Size, bp.p.Color = 0, Q0_(0.45, 0.45, 0.45), tint(0, "WingFx")
				end
				local wanted = bp.group == a7 or (a7 == "WingFx" and bp.group == "Wings")
				if not wanted or not bq or bp.alpha >= 1 or br.Position.Y < -100 then
					bp.p:Destroy()
				else
					bp.p.CFrame = br
					local bs = br.Position
					bm = bm and bm:Min(bs) or bs
					bn = bn and bn:Max(bs) or bs
				end
			end
			if not bm and a7 ~= "Aura" then
				return
			end
			local bo, bp, bq
			if a7 == "Aura" then
				bo, bp, bq = Q0_(0, -1, 0), 5.2, Q0_(0, 0.8, 1).Unit
			else
				bo, bp = (bm + bn) / 2, math.max((bn - bm).Magnitude / 2, 0.8)
				bq = Q0_(0, (a7 == "Wings" or a7 == "WingFx") and 0.1 or 0.5, 1).Unit
			end
			bb = { world = bc, cf = Q11_(bo + bq * bp * 3.4, bo) }
			a5[ba] = bb
		end
		bb.world:Clone().Parent = a6
		local bc = new("Camera", { FieldOfView = 30, CFrame = bb.cf }, a6)
		a6.CurrentCamera = bc
	end
	local function thumb(a6, a7, a8, a9)
		local ba = new(
			"ViewportFrame",
			{ Size = Q5_(1, -8, 0, a9), Position = Q4_(4, 28), BackgroundTransparency = 1, Ambient = Q3_(210, 210, 210), LightColor = T },
			a6
		)
		task.defer(function()
			if ba.Parent then
				buildThumb(ba, a7, a8)
			end
		end)
	end
	-- one card = one model: tap to turn it on, tap again to turn it off
	local function option(holder, title, order, active, tap, draw, tall)
		local frame = card(holder, title, order)
		if active then
			local border = frame:FindFirstChildOfClass("UIStroke")
			border.Color, border.Transparency, border.Thickness = T, 0, 2.5
		end
		local view = new("Frame", {
			Size = Q5_(1, -12, 0, tall or 92),
			Position = Q4_(6, 28),
			BackgroundColor3 = Q3_(10, 10, 18),
			BorderSizePixel = 0,
			ClipsDescendants = true,
		}, frame)
		round(view, 4)
		UI.tag(grad(new("UIStroke", { Color = T, Thickness = 1, Transparency = active and 0.2 or 0.75 }, view), aC, aE, 45), "glow")
		view.BackgroundColor3 = Q3_(38, 30, 44)
		draw(view)
		if not view:FindFirstChildOfClass("UIGradient") then
			grad(view, T, Q3_(110, 100, 120), 90)
		end
		local status = new("TextLabel", {
			Text = active and "✓ เปิดอยู่" or "แตะเพื่อเปิด",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = ay,
			Size = Q5_(1, -12, 0, 22),
			Position = Q4_(6, (tall or 92) + 32),
			BackgroundColor3 = active and aA or UI.btn,
		}, frame)
		UI.tag(status, active and "on" or "btn")
		round(status, 4)
		local hit = new("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 10 }, frame)
		local lift = new("UIScale", {}, view)
		hit.MouseEnter:Connect(function()
			i:Create(lift, TweenInfo.new(0.15), { Scale = 1.04 }):Play()
		end)
		hit.MouseLeave:Connect(function()
			i:Create(lift, TweenInfo.new(0.15), { Scale = 1 }):Play()
		end)
		hit.Activated:Connect(function()
			aq.play(active and "off" or "on")
			tap()
			aV()
		end)
	end
	local function model(kind, variant)
		return function(view)
			local port = new("ViewportFrame", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Ambient = Q3_(210, 210, 210),
				LightColor = T,
			}, view)
			task.defer(function()
				if port.Parent then
					buildThumb(port, kind, variant)
				end
			end)
		end
	end
	-- flat drawing helpers; positions are 0..1 of the preview box
	local function box(view, px, py, width, height, color, alpha, turn, radius)
		local shape = new("Frame", {
			AnchorPoint = Q6_(0.5, 0.5),
			Position = UDim2.fromScale(px, py),
			Size = Q4_(width, height),
			BackgroundColor3 = color,
			BackgroundTransparency = alpha or 0,
			BorderSizePixel = 0,
			Rotation = turn or 0,
		}, view)
		if radius then
			new("UICorner", { CornerRadius = UDim.new(radius, 0) }, shape)
		end
		return shape
	end
	local function stripe(view, x1, y1, x2, y2, thickness, color, alpha)
		local dx, dy = (x2 - x1) * 108, (y2 - y1) * 92
		box(view, (x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy), thickness, color, alpha, math.deg(math.atan2(dy, dx)))
	end
	local function scatter(view, count, width, height, color, low, high)
		local random = Random.new(count * 31 + width)
		for _ = 1, count do
			box(view, random:NextNumber(0.05, 0.95), random:NextNumber(low or 0.05, high or 0.95), width, height, color, 0.1, random:NextNumber(-35, 35), 0.5)
		end
	end
	local function skyArt(name)
		return function(view)
			local colors = {
				Aurora = { Q3_(8, 16, 40), Q3_(20, 60, 90) },
				Meteor = { Q3_(18, 12, 45), Q3_(65, 55, 105) },
				Galaxy = { Q3_(15, 3, 40), Q3_(85, 35, 130) },
				Snow = { Q3_(55, 75, 120), Q3_(160, 180, 215) },
				Sakura = { Q3_(150, 85, 140), Q3_(255, 175, 195) },
				Storm = { Q3_(20, 22, 35), Q3_(80, 85, 105) },
				Neon = { Q3_(95, 45, 115), Q3_(255, 180, 130) },
				Blood = { Q3_(30, 0, 5), Q3_(115, 15, 28) },
				Cycle = { Q3_(30, 40, 90), Q3_(255, 190, 130) },
			}
			local pair = colors[name]
			view.BackgroundColor3 = T
			new("UIGradient", { Color = Q8_(pair[1], pair[2]), Rotation = 90 }, view)
			if name == "Aurora" then
				scatter(view, 20, 2, 2, T, 0.05, 0.8)
				for i = 0, 8 do
					box(view, 0.1 + i * 0.1, 0.35 + math.sin(i * 0.9) * 0.12, 11, 42, i % 3 == 0 and Q3_(170, 110, 255) or Q3_(70, 255, 180), 0.45, 8, 0.5)
				end
			elseif name == "Meteor" then
				scatter(view, 18, 2, 2, T)
				for i = 0, 2 do
					stripe(view, 0.35 + i * 0.25, 0.08 + i * 0.1, 0.1 + i * 0.25, 0.45 + i * 0.15, 3, Q3_(255, 210, 170))
					box(view, 0.1 + i * 0.25, 0.45 + i * 0.15, 7, 7, T, 0, 0, 0.5)
				end
			elseif name == "Galaxy" then
				scatter(view, 30, 2, 2, T)
				for i = 0, 40 do
					local angle, size = i * 0.45, i * 0.0085
					box(view, 0.5 + math.cos(angle) * size, 0.5 + math.sin(angle) * size * 0.8, 5, 5, Q3_(220, 150, 255), i / 55, 0, 0.5)
				end
			elseif name == "Snow" then
				scatter(view, 34, 4, 4, T)
				box(view, 0.5, 1.05, 130, 26, T, 0, 0, 0.5)
			elseif name == "Sakura" then
				box(view, 0.75, 0.62, 30, 30, Q3_(255, 235, 200), 0, 0, 0.5)
				scatter(view, 24, 7, 4, Q3_(255, 215, 228))
			elseif name == "Storm" then
				scatter(view, 28, 1, 10, Q3_(170, 190, 230), 0.3, 0.95)
				box(view, 0.45, 0.12, 80, 26, Q3_(60, 64, 82), 0, 0, 0.5)
				stripe(view, 0.52, 0.2, 0.38, 0.52, 3, Q3_(255, 250, 180))
				stripe(view, 0.38, 0.52, 0.56, 0.52, 3, Q3_(255, 250, 180))
				stripe(view, 0.56, 0.52, 0.42, 0.9, 3, Q3_(255, 250, 180))
			elseif name == "Neon" then
				for i, radius in ipairs({ 66, 46, 24 }) do
					local ring = box(view, 0.5, 0.45, radius, radius, T, 1, 0, 0.5)
					new("UIStroke", { Color = i == 2 and Q3_(120, 240, 255) or Q3_(255, 225, 160), Thickness = 2 }, ring)
				end
				scatter(view, 14, 3, 3, Q3_(255, 240, 210))
			elseif name == "Blood" then
				box(view, 0.55, 0.4, 46, 46, Q3_(235, 45, 45), 0, 0, 0.5)
				box(view, 0.5, 0.36, 10, 10, Q3_(170, 20, 30), 0.3, 0, 0.5)
				box(view, 0.5, 1.02, 130, 22, Q3_(12, 0, 3), 0, -4)
			elseif name == "Cycle" then
				box(view, 0.25, 0.62, 28, 28, Q3_(255, 215, 90), 0, 0, 0.5)
				box(view, 0.75, 0.28, 24, 24, T, 0, 0, 0.5)
				box(view, 0.8, 0.24, 20, 20, pair[1], 0, 0, 0.5)
				scatter(view, 8, 2, 2, T, 0.05, 0.4)
			end
		end
	end
	local function tracerArt(kind)
		return function(view)
			local color = tint(0, "Tracer")
			box(view, 0.12, 0.8, 24, 14, Q3_(90, 90, 105))
			if kind == "Laser" then
				stripe(view, 0.2, 0.75, 0.88, 0.22, 4, color)
			elseif kind == "Twin" then
				stripe(view, 0.18, 0.7, 0.84, 0.16, 3, color)
				stripe(view, 0.24, 0.82, 0.92, 0.28, 3, color)
			else
				local points = { { 0.2, 0.75 }, { 0.36, 0.52 }, { 0.46, 0.64 }, { 0.62, 0.36 }, { 0.72, 0.45 }, { 0.88, 0.2 } }
				for i = 1, #points - 1 do
					stripe(view, points[i][1], points[i][2], points[i + 1][1], points[i + 1][2], 3, color)
				end
			end
			box(view, 0.88, 0.22, 12, 12, color, 0.25, 45)
		end
	end
	local function finisherArt(kind)
		return function(view)
			local color = tint(0, "Finisher")
			if kind == "Lightning" then
				stripe(view, 0.56, 0, 0.4, 0.38, 5, color)
				stripe(view, 0.4, 0.38, 0.6, 0.42, 5, color)
				stripe(view, 0.6, 0.42, 0.48, 0.82, 5, color)
				box(view, 0.48, 0.86, 60, 10, color, 0.4, 0, 0.5)
			elseif kind == "Soul" then
				box(view, 0.5, 0.35, 32, 32, color, 0.15, 0, 0.5)
				box(view, 0.45, 0.34, 6, 8, Q3_(10, 10, 18), 0, 0, 0.5)
				box(view, 0.55, 0.34, 6, 8, Q3_(10, 10, 18), 0, 0, 0.5)
				for i = 1, 5 do
					box(view, 0.5 + math.sin(i * 1.4) * 0.07, 0.48 + i * 0.09, 22 - i * 3, 14, color, 0.2 + i * 0.12, 0, 0.5)
				end
			else
				for i = 0, 11 do
					local angle = i / 12 * U
					stripe(view, 0.5 + math.cos(angle) * 0.14, 0.5 + math.sin(angle) * 0.16, 0.5 + math.cos(angle) * 0.4, 0.5 + math.sin(angle) * 0.46, 3, color)
				end
				box(view, 0.5, 0.5, 22, 22, T, 0, 0, 0.5)
			end
		end
	end
	local function part3d(world, size, position, color, material, shape)
		local piece3d = new("Part", {
			Size = size,
			CFrame = Q1_(position),
			Color = color,
			Material = material or Enum.Material.SmoothPlastic,
			Anchored = true,
		}, world)
		if shape then
			new("SpecialMesh", { MeshType = shape }, piece3d)
		end
		return piece3d
	end
	local function port3d(view, cameraAt, target)
		local port = new("ViewportFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Ambient = Q3_(190, 190, 200),
			LightColor = T,
		}, view)
		local world = new("WorldModel", {}, port)
		port.CurrentCamera = new("Camera", { FieldOfView = 30, CFrame = Q11_(cameraAt, target) }, port)
		return world
	end
	local function avatarArt(kind)
		return function(view)
			local source = ({
				Headless = "type=BundleThumbnail&id=201",
				Korblox = "type=BundleThumbnail&id=192",
				Horns = "type=Asset&id=215718515",
				RoyalCrown = "type=Asset&id=10159600649",
			})[kind]
			local picture = new("ImageLabel", {
				Image = "rbxthumb://" .. source .. "&w=420&h=420",
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 3,
			}, view)
			local headOnly = kind == "Horns" or kind == "RoyalCrown"
			local world = headOnly and port3d(view, Q0_(2, 3.2, -6), Q0_(0, 2.2, 0))
				or port3d(view, Q0_(3, 2, -12), Q0_(0, 0, 0))
			local port = view:FindFirstChildOfClass("ViewportFrame")
			task.spawn(function()
				for _ = 1, 100 do
					if not picture.Parent then
						return
					end
					if picture.IsLoaded then
						port:Destroy()
						return
					end
					task.wait(0.1)
				end
			end)
			local skin, shirt, pants = Q3_(235, 200, 165), Q3_(60, 110, 200), Q3_(45, 55, 80)
			part3d(world, Q0_(2, 2, 1), Q0_(0, 0, 0), shirt)
			part3d(world, Q0_(0.9, 2, 1), Q0_(-1.5, 0, 0), skin)
			part3d(world, Q0_(0.9, 2, 1), Q0_(1.5, 0, 0), skin)
			part3d(world, Q0_(0.95, 2, 1), Q0_(-0.5, -2, 0), pants)
			if kind == "Korblox" then
				local leg = part3d(world, Q0_(1, 1, 1), Q0_(0.5, -2, 0), m)
				new("SpecialMesh", {
					MeshType = Enum.MeshType.FileMesh,
					MeshId = "rbxassetid://902942096",
					TextureId = "rbxassetid://902843398",
				}, leg)
			else
				part3d(world, Q0_(0.95, 2, 1), Q0_(0.5, -2, 0), pants)
			end
			if kind == "Headless" then
				part3d(world, Q0_(0.5, 0.15, 0.5), Q0_(0, 1.08, 0), Q3_(150, 20, 30))
				return
			end
			part3d(world, Q0_(1.25, 1.25, 1.25), Q0_(0, 1.65, 0), skin)
			local color = tint(0, kind)
			if kind == "Horns" then
				for _, side in ipairs({ -1, 1 }) do
					for i = 0, 3 do
						local size = 0.45 - i * 0.08
						part3d(world, Q0_(size, 0.4, size), Q0_(side * (0.5 + i * 0.16), 2.3 + i * 0.27, 0), Q3_(255, 90 + i * 40, 20), Enum.Material.Neon)
					end
				end
			elseif kind == "RoyalCrown" then
				part3d(world, Q0_(1.4, 0.3, 1.4), Q0_(0, 2.42, 0), color, Enum.Material.Neon)
				for x = -1, 1 do
					for z3 = -1, 1 do
						if x ~= 0 or z3 ~= 0 then
							part3d(world, Q0_(0.25, 0.5, 0.25), Q0_(x * 0.55, 2.8, z3 * 0.55), color, Enum.Material.Neon)
						end
					end
				end
			end
		end
	end
	local function skinArt(kind)
		return function(view)
			local world = port3d(view, Q0_(2, 1.2, -9), Q0_(0, 0, 0))
			local style = aU.styles[kind]
			local color = style[3] or tint(0, "Skin")
			for _, shape in ipairs({
				{ Q0_(3.2, 0.7, 0.5), Q0_(0, 0.3, 0) },
				{ Q0_(1.6, 0.25, 0.25), Q0_(-2.3, 0.4, 0) },
				{ Q0_(0.6, 1.3, 0.45), Q0_(0.9, -0.6, 0) },
				{ Q0_(0.5, 1, 0.4), Q0_(-0.3, -0.45, 0) },
				{ Q0_(0.9, 0.5, 0.45), Q0_(2, 0.2, 0) },
			}) do
				local gun = part3d(world, shape[1], shape[2], color, style[1])
				gun.Reflectance = style[2]
			end
		end
	end
	local function crossArt(style)
		return function(view)
			PV.cross(style, view)
		end
	end
	local function heightRow(a6, a7, a8, a9)
		local ba = row(string.format("%s %+.2f", a6, a7))
		pill(ba, "ขึ้น", 50, 66, function()
			a8(a9)
			aV()
		end)
		pill(ba, "ลง", 50, 10, function()
			a8(-a9)
			aV()
		end)
	end
	function UI.home(makeGrid, makeCard)
		local holder = makeGrid(82)
		holder:FindFirstChildOfClass("UIGridLayout").CellSize = Q4_(178, 82)
		for order, item in ipairs({
			{ "🪶", "Wings", "โมเดล" },
			{ "🔥", "Aura", "ออร่า" },
			{ "♛", "โมเดลทั้งหมด", "โมเดล" },
		}) do
			local frame = makeCard(holder, item[2], order)
			frame:FindFirstChildOfClass("TextLabel").Position = Q4_(0, 52)
			text(frame, item[1], 28, Q4_(0, 10), Q5_(1, 0, 0, 34), { TextXAlignment = Enum.TextXAlignment.Center })
			local hit = new("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 10 }, frame)
			hit.Activated:Connect(function()
				aW, UI.sub = item[3], item[3] == "โมเดล"
				aV()
			end)
		end
	end
	function UI.swatches(makeGrid)
		local holder = makeGrid(34)
		holder:FindFirstChildOfClass("UIGridLayout").CellSize = Q4_(34, 34)
		for order, rgb in ipairs({ { 122, 52, 235 }, { 30, 120, 255 }, { 200, 40, 230 }, { 235, 40, 90 }, { 240, 140, 30 }, { 30, 190, 70 }, { 40, 190, 180 } }) do
			local color = Q3_(rgb[1], rgb[2], rgb[3])
			local swatch = new("TextButton", { Text = "", BackgroundColor3 = color, LayoutOrder = order }, holder)
			round(swatch, 9)
			swatch.Activated:Connect(function()
				N.ui.colors.on = { color:ToHSV() }
				N.ui.colors.glow1 = { color:ToHSV() }
				UI.apply()
				aV()
			end)
		end
	end
	local a6
	function aV()
		local a7 = aW .. tostring(aX) .. tostring(UI.sub)
		UI.layout(aW == "โมเดล" and not UI.sub and not aX)
		local a8, a9 = a7 == a6 and aN.CanvasPosition or Vector2.zero, a7 ~= a6
		a6 = a7
		for ba, bb in ipairs({ aK, aN }) do
			for bc, bd in ipairs(bb:GetChildren()) do
				if bd:IsA("GuiObject") then
					bd:Destroy()
				end
			end
		end
		for ba, bb in ipairs({
			"โมเดล",
			"อวตาร",
			"ออร่า",
			"Skybox",
			"เป้า",
			"UI",
			"เซฟ",
			"สกิน",
		}) do
			local bc = aW == bb
			local names = { "Cosmetics", "Avatar", "Effects", "Skybox", "Crosshair", "Colors", "Settings", "Skins" }
			local bd = button(aK, "     " .. names[ba], bc and aA or ax, function()
				aW, aX, aZ, UI.sub = bb, nil, nil, nil
				aV()
			end, { Size = Q4_(140, 36), LayoutOrder = ba, TextXAlignment = Enum.TextXAlignment.Left })
			if bc then
				stroke(bd, nil, 0).Thickness = 1.5
			end
			local mark = new("Frame", { AnchorPoint = Q6_(0, 0.5), Position = Q5_(0, 8, 0.5, 0), Size = Q4_(bc and 5 or 3, bc and 20 or 12), Rotation = 14, BackgroundColor3 = bc and T or aE, BorderSizePixel = 0 }, bd)
			round(mark, 2)
		end
		text(aK, "  NAVIGATION", 10, Q4_(0, 0), Q4_(140, 16), { LayoutOrder = 0, TextTransparency = 0.4 })
		a4 = 0
		if aX then
			colorEditor()
		elseif aW == "โมเดล" and not UI.sub then
			UI.home(grid, card)
		elseif aW == "โมเดล" then
			switch(row("Potato graphic (ภาพเรียบ ลื่นขึ้น)"), o.Potato, 10, function()
				o.Potato = not o.Potato
			end)
			switch(row("แสดงปุ่ม PT บนจอ"), o.ShowPT, 10, function()
				o.ShowPT = not o.ShowPT
				writeStore()
			end)
			local function section(title, list, isOn, tap, draw)
				row(title)
				local holder = grid(152)
				for order, item in ipairs(list) do
					local key = item[1]
					local active = isOn(key)
					option(holder, item[2], order, active, function()
						tap(key, active)
					end, draw(key))
				end
			end
			section(
				"ปีก",
				{ { "Blade", "ใบมีด" }, { "Angel", "เทวทูต" }, { "Demon", "ปีศาจ" }, { "Cyber", "ไซเบอร์" }, { "Butterfly", "ผีเสื้อ" }, { "Crystal", "คริสตัล" } },
				function(key)
					return o.Wings and p.WingStyle == key
				end,
				function(key, active)
					o.Wings, p.WingStyle = not active, key
					aj()
				end,
				function(key)
					return model("Wings", key)
				end
			)
			section(
				"วงแหวน",
				{ { "Royal", "ราชันย์" }, { "Angel", "นางฟ้า" }, { "Swords", "ดาบลอย" }, { "Atom", "อะตอม" }, { "Demon", "หนามปีศาจ" }, { "Clock", "นาฬิกา" } },
				function(key)
					return o.Halo and p.HaloStyle == key
				end,
				function(key, active)
					o.Halo, p.HaloStyle = not active, key
					aj()
				end,
				function(key)
					return model("Halo", key)
				end
			)
			section(
				"ของตกแต่งอื่น",
				{ { "Crown", "มงกุฎ" }, { "Orbs", "ลูกแก้ว" }, { "Outline", "ขอบเรืองแสง" } },
				function(key)
					return o[key]
				end,
				function(key, active)
					o[key] = not active
				end,
				function(key)
					if key == "Outline" then
						return function(view)
							local body = box(view, 0.5, 0.58, 30, 42, Q3_(35, 35, 48))
							local head = box(view, 0.5, 0.24, 22, 22, Q3_(35, 35, 48), 0, 0, 0.5)
							for _, shape in ipairs({ body, head }) do
								new("UIStroke", { Color = tint(0, "Outline"), Thickness = 3 }, shape)
							end
						end
					end
					return model(key)
				end
			)
			section(
				"เอฟเฟกต์ปีก",
				{ { "Inferno", "เพลิงนรก" }, { "Storm", "สายฟ้า" }, { "Galaxy", "กาแล็กซี" }, { "Sakura", "ซากุระ" }, { "Void", "มิติมืด" }, { "Pixel", "8 บิต" } },
				function(key)
					return p.WingFx == key
				end,
				function(key, active)
					p.WingFx = active and "Off" or key
					aj()
				end,
				function(key)
					return model("WingFx", key)
				end
			)
			switch(row("เอฟเฟกต์ประจำโมเดล"), o.ModelFx, 10, function()
				o.ModelFx = not o.ModelFx
				aj()
			end)
			for _, item in ipairs({
				{ "Wings", "ปีก" },
				{ "WingEdge", "ขอบปีก" },
				{ "WingFx", "ละอองปีก" },
				{ "Halo", "วงแหวน" },
				{ "Crown", "มงกุฎ" },
				{ "Orbs", "ลูกแก้ว" },
				{ "Outline", "ขอบเรืองแสง" },
			}) do
				colorRow(item[1], item[2])
			end
			switch(row("โหมดลื่น (ลดชิ้นส่วน)"), q, 10, function()
				q = not q
				aj()
			end)
		elseif aW == "อวตาร" then
			row("โมเดลตัวละคร")
			local looks = grid(206)
			looks:FindFirstChildOfClass("UIGridLayout").CellSize = Q4_(194, 206)
			for order, item in ipairs({
				{ "Headless", "Headless" },
				{ "Korblox", "Korblox" },
				{ "Horns", "เขาไฟ" },
				{ "RoyalCrown", "มงกุฎ 8 บิต" },
			}) do
				local key = item[1]
				option(looks, item[2], order, o[key], function()
					o[key] = not o[key]
					aj()
				end, avatarArt(key), 146)
			end
			heightRow("ความสูงขา", F, function(ba)
				F += ba
			end, 0.05)
			heightRow("ความสูงเขา", H, function(ba)
				H += ba
			end, 0.05)
			heightRow("ความสูงมงกุฎ 8 บิต", I, function(ba)
				I += ba
			end, 0.05)
			heightRow("ความสูงวงแหวน", G, function(ba)
				G += ba
			end, 0.1)
			row("สกินอาวุธ")
			local skins = grid(152)
			for order, item in ipairs({
				{ "Neon", "นีออน" },
				{ "Gold", "ทอง" },
				{ "Chrome", "โครเมียม" },
				{ "Ghost", "พลังงาน" },
				{ "Glass", "แก้ว" },
			}) do
				local key = item[1]
				local active = o.Skin and p.Skin == key
				option(skins, item[2], order, active, function()
					aU.restore()
					o.Skin, p.Skin = not active, key
				end, skinArt(key))
			end
			colorRow("Skin", "สกินอาวุธ")
			row("กล้องและปุ่ม")
			for ba, bb in ipairs({
				{ "ShiftLock", "Shift Lock" },
				{ "ThirdPerson", "มุมมองบุคคลที่ 3" },
				{ "ShowSL", "แสดงปุ่ม SL" },
				{ "Show3P", "แสดงปุ่ม 3P" },
				{ "ShowPT", "แสดงปุ่ม PT (Potato)" },
				{ "Streamer", "โหมดสตรีมเมอร์ (ซ่อนชื่อ)" },
				{ "HideArms", "ซ่อนมือในมุมมอง FPS" },
			}) do
				switch(row(bb[2]), o[bb[1]], 10, function()
					o[bb[1]] = not o[bb[1]]
				end)
			end
			switch(row("ปรับ FOV เอง"), o.FovOn, 10, function()
				o.FovOn = not o.FovOn
				writeStore()
			end)
			local fovRow = row("FOV " .. tostring(o.FOV))
			for _, item in ipairs({ { "+5", 5, 66 }, { "-5", -5, 10 } }) do
				pill(fovRow, item[1], 50, item[3], function()
					o.FOV = math.clamp(o.FOV + item[2], 70, 120)
					o.FovOn = true
					writeStore()
					aV()
				end)
			end
		elseif aW == "สกิน" then
			row("Skin changer (เห็นเฉพาะเครื่องคุณ)")
			local holder = grid(152)
			for order, item in ipairs({
				{ "", "ตัวเดิม", Color3.fromRGB(90, 90, 100) },
				{ "gold", "ทองคำ", Color3.fromRGB(255, 200, 60) },
				{ "shadow", "เงาดำ", Color3.fromRGB(15, 15, 20) },
				{ "neon", "นีออน", Color3.fromRGB(0, 230, 255) },
				{ "ice", "น้ำแข็ง", Color3.fromRGB(175, 225, 255) },
				{ "roblox", "Roblox", Color3.fromRGB(226, 35, 26) },
				{ "builderman", "builderman", Color3.fromRGB(40, 127, 71) },
				{ "shedletsky", "Shedletsky", Color3.fromRGB(245, 205, 48) },
				{ "knight", "อัศวินไซเบอร์", Color3.fromRGB(0, 140, 170) },
			}) do
				option(holder, item[2], order, (o.Look or "") == item[1], function()
					o.Look = item[1]
					writeStore()
				end, function(view)
					view.BackgroundColor3 = item[3]
				end)
			end
		elseif aW == "ออร่า" then
			local holder = grid(152)
			for order, item in ipairs({ { "Nova", "โนวา" }, { "Pulse", "คลื่นพลัง" }, { "Spark", "ประกายไฟ" }, { "Wisp", "หมอกวิญญาณ" } }) do
				local key = item[1]
				local active = p.Aura == key
				option(holder, item[2], order, active, function()
					p.Aura = active and "Off" or key
					aj()
				end, model("Aura", key))
			end
			colorRow("Aura", "ออร่า")
			colorRow("AuraFx", "ละอองออร่า")
		elseif aW == "Skybox" then
			local function clockText(hour)
				return string.format("เวลา %02d:%02d น.", math.floor(hour), math.floor(hour % 1 * 60))
			end
			local now = p.SkyTime or game:GetService("Lighting").ClockTime
			local title
			local shade = bar(p.SkyTime and clockText(now) or "เวลา (อัตโนมัติ)", now / 24, Q8_({
				ColorSequenceKeypoint.new(0, Q3_(12, 16, 48)),
				ColorSequenceKeypoint.new(0.25, Q3_(255, 150, 110)),
				ColorSequenceKeypoint.new(0.5, Q3_(135, 200, 255)),
				ColorSequenceKeypoint.new(0.75, Q3_(255, 130, 90)),
				ColorSequenceKeypoint.new(1, Q3_(12, 16, 48)),
			}), function(value)
				-- 15 minute steps
				p.SkyTime = math.floor(value * 95 + 0.5) / 4
				title.Text = clockText(p.SkyTime)
			end)
			title = shade.Parent.Parent:FindFirstChildOfClass("TextLabel")
			pill(row("ตั้งเวลาตามธีม"), "อัตโนมัติ", 90, 10, function()
				p.SkyTime = nil
				writeStore()
				aV()
			end)
			local holder = grid(152)
			for order, item in ipairs({
				{ "Aurora", "แสงเหนือ" },
				{ "Meteor", "ฝนดาวตก" },
				{ "Galaxy", "กาแล็กซี" },
				{ "Snow", "หิมะ" },
				{ "Sakura", "ซากุระ" },
				{ "Storm", "พายุ" },
				{ "Neon", "วงเวทสวรรค์" },
				{ "Blood", "จันทร์สีเลือด" },
				{ "Cycle", "วันคืนเร่ง" },
			}) do
				local key = item[1]
				local active = p.Skybox == key
				option(holder, item[2], order, active, function()
					p.Skybox = active and "Off" or key
					aq.sky(p.Skybox)
				end, skyArt(key))
			end
		elseif aW == "เป้า" then
			row("เป้ากลางจอ")
			local crosses = grid(152)
			for index, title in ipairs(am) do
				local active = C.on and C.style == index
				option(crosses, title, index, active, function()
					C.on, C.style = not active, index
					ao()
				end, crossArt(index))
			end
			local speeds = { [0] = "หยุด", [2] = "ช้า", [5] = "เร็ว" }
			pill(row("ความเร็วหมุน"), speeds[C.speed] or "ช้า", 74, 10, function()
				C.speed = C.speed == 0 and 2 or C.speed == 2 and 5 or 0
				aV()
			end)
			pill(row("ขนาดเป้า"), C.size .. "x", 74, 10, function()
				C.size = C.size >= 2 and 0.5 or C.size + 0.25
				aV()
			end)
			colorRow("Cross", "เป้า")
			row("แนวกระสุน")
			local tracers = grid(152)
			for order, item in ipairs({ { "Laser", "เลเซอร์" }, { "Bolt", "สายฟ้า" }, { "Twin", "คู่" } }) do
				local key = item[1]
				local active = o.Tracer and p.Tracer == key
				option(tracers, item[2], order, active, function()
					o.Tracer, p.Tracer = not active, key
				end, tracerArt(key))
			end
			colorRow("Tracer", "กระสุน")
			row("ฟินิชเชอร์")
			local finishers = grid(152)
			for order, item in ipairs({ { "Lightning", "สายฟ้า" }, { "Soul", "วิญญาณ" }, { "Nova", "ซูเปอร์โนวา" } }) do
				local key = item[1]
				local active = p.Finisher == key
				option(finishers, item[2], order, active, function()
					p.Finisher = active and "Off" or key
				end, finisherArt(key))
			end
			colorRow("Finisher", "ฟินิชเชอร์")
			switch(row("เสียงฟินิชเชอร์"), o.SoundFinish, 10, function()
				o.SoundFinish = not o.SoundFinish
			end)
			pill(row("ทดสอบฟินิชเชอร์"), "ดู", 74, 10, function()
				local bb = j.Character
				local bc = bb and bb:FindFirstChild("HumanoidRootPart")
				if not bc then
					return
				end
				setOpen(false)
				aq.finish(bc.Position + bc.CFrame.LookVector * 14)
			end)
			pill(row("ปุ่มยิง (มือถือ)"), C.fx and "ตั้งใหม่" or "ตั้งค่า", 90, 10, function()
				setOpen(false)
				aq.calibrate()
			end)
		elseif aW == "UI" then
			row("สีธีมสำเร็จรูป")
			UI.swatches(grid)
			bar(
				"ความทึบพื้นหลัง (10% - 100%)",
				(N.ui.alpha - 0.1) / 0.9,
				Q8_(Q3_(25, 25, 30), T),
				function(value)
					N.ui.alpha = 0.1 + value * 0.9
					UI.apply()
				end
			)
			for _, item in ipairs(UI.list) do
				local key, title = item[1], item[2]
				local line = row("สี" .. title)
				local swatch = new("Frame", {
					AnchorPoint = Q6_(1, 0.5),
					Position = Q5_(1, -92, 0.5, 0),
					Size = Q4_(48, 22),
					BackgroundColor3 = UI.get(key),
				}, line)
				round(swatch, 4)
				new("UIStroke", { Color = T, Thickness = 2 }, swatch)
				pill(line, "ปรับสี", 74, 10, function()
					aX, aY = "ui:" .. key, title
					aV()
				end)
			end
			pill(row("คืนค่า UI ทั้งหมด"), "รีเซ็ต", 74, 10, function()
				N.ui.colors, N.ui.alpha = {}, 0.9
				UI.apply()
				aV()
			end)
		else
			for ba = 1, 3 do
				local bb = tostring(ba)
				local bc = row("ช่อง " .. ba .. (N.presets[bb] and "" or " (ว่าง)"))
				pill(bc, "โหลด", 60, 76, function()
					if not N.presets[bb] then
						return
					end
					restore(N.presets[bb])
					aj()
					ao()
					aq.sky(p.Skybox)
					aV()
				end, N.presets[bb] ~= nil)
				pill(bc, "เซฟ", 60, 10, function()
					N.presets[bb] = snapshot()
					aV()
				end)
			end
			pill(
				row("ออโต้โหลด"),
				N.auto == 0 and "ปิด" or "ช่อง " .. N.auto,
				74,
				10,
				function()
					N.auto = (N.auto + 1) % 4
					aV()
				end
			)
			switch(row("Auto execute"), M, 10, function()
				M = not M
				if not M then
					return
				end
				if not ak then
					notify("ตัวรันนี้ไม่รองรับ Auto execute")
				elseif type(a.VisualProXURL) ~= "string" and not fileExists(R) then
					notify(
						"ยังไม่มีไฟล์ "
							.. R
							.. " ให้บันทึกสคริปต์ไว้ที่นั่นก่อน"
					)
				end
			end)
			for ba, bb in ipairs({
				{ "SoundLoad", "เสียงโหลดเสร็จ" },
				{ "SoundToggle", "เสียงเปิด/ปิด" },
				{ "SoundDeath", "เสียงตอนตาย" },
				{ "SoundKill", "เสียงตอนฆ่า" },
			}) do
				switch(row(bb[2]), o[bb[1]], 10, function()
					o[bb[1]] = not o[bb[1]]
				end)
			end
			for _, entry in ipairs({ { "kill", "KillSound", "เลือกเสียงตอนฆ่า" }, { "death", "DeathSound", "เลือกเสียงตอนตาย" } }) do
				local kind, key, title = entry[1], entry[2], entry[3]
				local current = aq.pick and aq.pick(kind)[1] or "-"
				pill(row(title), current .. "  ▼", 130, 10, function()
					if not aq.choices then
						return
					end
					local veil = new("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4, ZIndex = 60 }, aH)
					local box = new("Frame", { AnchorPoint = Q6_(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = Q4_(270, 320), BackgroundColor3 = aw, Active = true }, veil)
					round(box, 8)
					stroke(box, nil, 0.1)
					text(box, title, 15, Q4_(14, 8), Q4_(200, 26), { Font = Enum.Font.GothamBold })
					button(box, "X", aB, function()
						veil:Destroy()
					end, { Size = Q4_(28, 24), Position = Q5_(1, -38, 0, 9) })
					local list = new("ScrollingFrame", { Position = Q4_(10, 42), Size = Q5_(1, -20, 1, -52), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = Q5_(), AutomaticCanvasSize = Enum.AutomaticSize.Y }, box)
					new("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, list)
					local function add(index, name)
						local chosen = (p[key] or 1) == index
						button(list, name, chosen and aA or ax, function()
							p[key] = index
							writeStore()
							aq.play(kind, true)
							veil:Destroy()
							aV()
						end, { Size = Q5_(1, -6, 0, 34), LayoutOrder = index == 0 and 99 or index })
					end
					for index, choice in ipairs(aq.choices[kind]) do
						add(index, choice[1])
					end
					add(0, "ไฟล์ของฉัน (" .. kind .. ".mp3)")
					for _, item in ipairs(veil:GetDescendants()) do
						if item:IsA("GuiObject") then
							item.ZIndex = item == box and 201 or 203
						end
					end
					veil.ZIndex = 200
					veil.Activated:Connect(function()
						veil:Destroy()
					end)
				end)
			end
			local ba, bb = false, nil
			bb = pill(row("ปิดสคริปต์"), "ปิด", 90, 10, function()
				if not ba then
					ba = true
					bb.Text = "กดอีกครั้ง"
					return
				end
				writeStore()
				task.defer(a.VisualProXStop)
			end)
		end
		aN.CanvasPosition = a8
		if a9 and aH.Visible then
			UI.cascade()
		end
		writeStore()
	end
	do
		local a7, a8 = new("WorldModel", {}, aM), new("Camera", { FieldOfView = 40 }, aM)
		aM.CurrentCamera = a8
		local a9, ba, bb, bc, bd, be, bf, bg, bh, bi, bj, bk = nil, {}, {}, {}, {}, 0.5, false, 0, 0, nil, nil, nil
		local function still(bl)
			bl.Anchored, bl.CanCollide = true, false
			bl.LocalTransparencyModifier = 0
		end
		local function dot(bl)
			local bm = new("Part", { Size = bl, Material = Enum.Material.Neon, Anchored = true }, a7)
			new("SpecialMesh", { MeshType = Enum.MeshType.Sphere }, bm)
			return bm
		end
		local function rebuildPreview(bl)
			a7:ClearAllChildren()
			table.clear(ba)
			table.clear(bb)
			table.clear(bc)
			table.clear(bd)
			local bm, bn, bo, bp =
				s.CFrame:Inverse(),
				body(bl, "UpperTorso", "Torso"),
				body(bl, "Head", "Head"),
				bl:FindFirstChildOfClass("Humanoid")
			local bq = bp and bp.RigType == Enum.HumanoidRigType.R15
			bi = bm * bn.CFrame * Q1_(0, bq and -0.2 or 0, 0)
			bk = bm * bo.CFrame
			bj = bk * Q1_(0, -1.5, 0)
			local br = bl.Archivable
			bl.Archivable = true
			local bs = bl:Clone()
			bl.Archivable = br
			if bs then
				for bt, bu in ipairs(bs:GetDescendants()) do
					if
						bu:IsA("LuaSourceContainer")
						or bu:IsA("JointInstance")
						or bu:IsA("ParticleEmitter")
						or bu:IsA("Trail")
					then
						bu:Destroy()
					elseif bu:IsA("BasePart") then
						still(bu)
						bu.CFrame = bm * bu.CFrame
					end
				end
				bs.Parent = a7
			end
			if ag then
				local bt = ag:Clone()
				bt:ClearAllChildren()
				local bu = ag:FindFirstChildOfClass("SpecialMesh")
				if bu then
					bu:Clone().Parent = bt
				end
				still(bt)
				bt.CFrame = bm * ag.CFrame
				bt.Parent = a7
			end
			for bt, bu in ipairs(z) do
				local bv = bu.p:Clone()
				for bw, bx in ipairs(bv:GetChildren()) do
					if not bx:IsA("SpecialMesh") then
						bx:Destroy()
					end
				end
				bv.Parent = a7
				ba[bt] = bv
			end
			for bt, bu in pairs(J) do
				for bv, bw in ipairs(bu.parts) do
					local bx = bw.p:Clone()
					still(bx)
					bx.Parent = a7
					table.insert(bb, { p = bx, hat = bu, offset = bw.offset, head = bo })
				end
			end
			for bt = 1, 20 do
				bc[bt] = dot(Q0_(0.14, 0.3, 0.14))
			end
		end
		aM.InputBegan:Connect(function(bl)
			if bl.UserInputType == Enum.UserInputType.MouseButton1 or bl.UserInputType == Enum.UserInputType.Touch then
				bf, bg = true, bl.Position.X
			end
		end)
		hook(h.InputChanged, function(bl)
			if
				bf and (
					bl.UserInputType == Enum.UserInputType.MouseMovement
					or bl.UserInputType == Enum.UserInputType.Touch
				)
			then
				be -= (bl.Position.X - bg) * 0.015
				bg = bl.Position.X
			end
		end)
		hook(h.InputEnded, function(bl)
			if bl.UserInputType == Enum.UserInputType.MouseButton1 or bl.UserInputType == Enum.UserInputType.Touch then
				bf = false
			end
		end)
		hook(f.RenderStepped, function(bl)
			if not aH.Visible then
				return
			end
			if not bf then
				be += bl * 0.35
			end
			local bm = Q0_(0, 0.8, 0)
			local far = UI.wide and 19 or 24
			a8.CFrame = Q11_(bm + Q0_(Q12_(be) * far, 3, Q13_(be) * far), bm)
			bh += bl
			if bh < (q and 1 / 20 or 1 / 30) then
				return
			end
			bh = 0
			local bn = j.Character
			if not (r and bn and s and s.Parent and bn:FindFirstChild("HumanoidRootPart")) then
				return
			end
			local bo = 0
			for bp, bq in pairs(J) do
				bo += #bq.parts
			end
			local bp =
				table.concat({ L, #z, bo, tostring(o.Headless), tostring(o.Korblox), string.format("%.2f", F) }, "/")
			if bp ~= a9 then
				a9 = bp
				rebuildPreview(bn)
			end
			local bq = { Wings = bi, Halo = bj, Crown = bj, RoyalCrown = bj }
			for br, bs in ipairs(z) do
				local bt = ba[br]
				if bt then
					if ah(bs.group) then
						bt.CFrame = (bq[bs.group] or Q1_()) * bs.cf()
						bt.Transparency, bt.Color = bs.alpha, bs.p.Color
						local bu, bv =
							bt:FindFirstChildOfClass("SpecialMesh"), bs.p:FindFirstChildOfClass("SpecialMesh")
						if bu and bv then
							bu.Scale = bv.Scale
						end
					else
						bt.Transparency = 1
					end
				end
			end
			for br, bs in ipairs(bb) do
				bs.p.CFrame = bk * Q1_(0, bs.hat.height(), 0) * bs.offset(bs.head)
			end
			for br, bs in ipairs(bc) do
				local bt, bu, bv = (B * 0.6 + br * 0.157) % 1, br * 2.4 + B * 0.5, 1.2 + (br % 4) * 0.4
				bs.CFrame = Q1_(Q13_(bu) * bv, t + bt * 4, Q12_(bu) * bv)
				bs.Color = tint(0.2, "AuraFx")
				bs.Transparency = p.Aura == "Off" and 1 or bt
			end
		end)
	end
	local function isPress(a7)
		return a7.UserInputType == Enum.UserInputType.MouseButton1 or a7.UserInputType == Enum.UserInputType.Touch
	end
	for a7, a8 in ipairs({ { aJ, aH } }) do
		a8[1].InputBegan:Connect(function(a9)
			if isPress(a9) then
				a0, a1, a2, a3 = a8[2], a9.Position, a8[2].Position, false
			end
		end)
	end
	hook(h.InputChanged, function(a7)
		if a7.UserInputType ~= Enum.UserInputType.MouseMovement and a7.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		if a_ then
			a_(a7)
		end
		if a0 then
			local a8 = a7.Position - a1
			if a8.Magnitude > 8 then
				a3 = true
			end
			if a3 then
				a0.Position = a2 + Q4_(a8.X, a8.Y)
			end
		end
	end)
	hook(h.InputEnded, function(a7)
		if not isPress(a7) then
			return
		end
		a0 = nil
		if a_ then
			a_ = nil
			aN.ScrollingEnabled = true
			writeStore()
		end
	end)
	aO.Activated:Connect(function()
		setOpen(not aR)
	end)
	ao()
	aV()
	hook(j.CharacterAdded, aj)
	hook(j.CharacterRemoving, ai)
	if j.Character then
		task.spawn(aj)
	end
	a.VisualProXStop = function()
		aU.restore()
		aT.stop()
		UI.potato(false)
		aq.sky("Off")
		if aq.resetTime then
			aq.resetTime()
		end
		aq.stopTracer()
		for a7, a8 in ipairs(b) do
			a8:Disconnect()
		end
		ai()
		au:Destroy()
		an:Destroy()
	end
	for a7, a8 in ipairs(workspace:GetChildren()) do
		if a8.Name == "VisualProFX" and a8 ~= r then
			a8:Destroy()
		end
	end
	aq.sky(p.Skybox)
	aq.play("load")
	UI.splash(function()
		aV()
	end)
	print("[VisualProX] V43 loaded")
end, function(a)
	report(tostring(a))
	warn(debug.traceback())
end)
