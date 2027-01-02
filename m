Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798901747;
	b=odIceqdHJl4zez3PSEcTLTjHsvUrwwFYWxqLlhjCk34rkpUcX42W65tGNDYKHaqtiDt7
	 Ce7YrjyBbR/Ls7+WD0cmT/jIuq3PywAsTSrBXmaHgnW2j8jRsRQjbe0xRBfav0LBWYdf3
	 mKzEncibzubWgYBH5YtGfV3SYHhYWQ8JSVsYSJnPPtkb9Dc2XkE+HToKLGY2l8Pb3MUtG
	 W+p2/iD5ATBpUzyXjsF66dWCmTjagklOQto/GZd9bg09N2cl0GwKJtjDiTVVBZ/4opb4L
	 mxMqqesRoQt/Jz1ovd3jeJbC6bqNArUAJHO4JOQMqzWsnvbhLNnY0/uPydyP8cyORdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901747;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=oRbHiCe/kVwyNt+XQK4N8IFId5dz4s+gTXjaTCl02OE=;
	b=KBEQb/M5LkfTtn1Tf540Bc5cgod/eBmaxZJPGEzAb2P0Yo2Cjhx774VJBXDuSQjwEy+G
	 X+mEiOmTsb5resJp/t9LPmAiKvf9XCTB8jyaXSpoo+oMaVs9S4xeC23FGEGzyAIqgeMC1
	 muS0m17Dbg3eAIEowCvRcrGqosKE/EwaUZSSXK+jIsP2H4zf+bt3VItOwcpXINK471cnn
	 qEZREE3GXtmsBaNCzopi7+BzM1WKsd8uAGkoE2ZEx9kOxEkn0F9eAQasY2ALI+zwyy6Vb
	 +XH5VBjmkogttyRy0xD4lyGar3ShPsM3oR9sPtQ29i1wjeh3nw7LY7h0kFvxuDjsNmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icdHGVjR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423C2606A683;
	Sat,  2 Jan 2027 14:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icdHGVjR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798901747;
	b=rgA+iXPJZ9I8gHE7M0V2AOOQOlZCJUM6GQAJMhIDeArwUoNJJTMvq06gGuwlz5kN0gtq
	 qUbhrRnL6nOTkFjBV8PsY1acU4l/X1QBSWw9l+0smDqrbratr6m/p4RvTYNujOjNlSDOg
	 hmOSShp0wSUNx5chaoy8/cm3LUDk7p80xymcKi4dBEL2nTTG9G4+iB8kyqxYdB4EdX2pY
	 DxWu9OY++hvZc5fb1oKpFYh7o7xwi+8CCIHpcWl/MzKoxu/Eqb2BQZpxaAylPRZOSGkVL
	 xmvm2VeZGRyRgzOvVnLnzuI/UtgGT6b1vA/GZB8jXpq5CclpJ5yMJEhsl9uCx5yuOew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798901747;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oRbHiCe/kVwyNt+XQK4N8IFId5dz4s+gTXjaTCl02OE=;
	b=ZKevzzJBMBmSFcsQbNIlZANvYMw8vNRrZOoMJloFIjUli489GKdspy5nYxBLvOPYc/6t
	 wZR4AvTcJ0s93efyTPaQTcKGvANsfKj6nv2T7f+L4GURRjeStJSZMIl2vQDbApGiRagcB
	 XMEYxrv+S94rDzGKPKIx6O3IgSgEje9Fq92n1Spw0qSWz6bWDdg4MhUq8UdducuQ6QK+z
	 +CJequq/VGXljqqlnsgqgvRF66vRKz54D8MEB0DFrZX/LaSBbMuihXY7ZhEL29NT/k4Bd
	 ibj0km1BP3C/qVnRkZu8ADo7+zVrFL8bizDokPSabJFlkktUzt/fuDQkTGXJ8LgwiwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF16C1F000C4;
	Sat,  2 Jan 2027 14:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901747;
	bh=oRbHiCe/kVwyNt+XQK4N8IFId5dz4s+gTXjaTCl02OE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=icdHGVjRRXio4WXqGLmxlrubqq9yBx0Lgv7pT2CJowH8RhMWhFs9ibfmfOegoJwn9
	 HIXFyFO02maWnhhOBeXxxUo4DCd9z3gusxewwvpKdDrpeRgWQFm7Fh+EQ9x9LRk22a
	 SIglgZmkJO/iY0gdu+k/EbckUR9IiSMpTR0InQrmx1ef7Zc/6/9672dvPVzRhdI1AC
	 tWUS+5cm/tg94723NbVytm+CkngUdoHOB4IBKqPiJTGwIx1WsAynPevFKWfi1xCnUr
	 MtshcQs76rtscB0bf9AyClHcxkGl3xsk6UhnMk8OcJO0lFo1woAvLC8JgorG2hI0se
	 rjR6DBlIQa3Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 417C9595E4;
	Sat,  2 Jan 2027 14:55:46 +0000 (UTC)
From: Daniel Nagy via B4 Relay <devnull+andy1210.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:55:46 +0100
Subject: [PATCH] interconnect: qcom: sm8350: Link the gem_noc PCIe port to
 config_noc
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-sm8350-icc-pcie-v1-1-ed39b34ea856@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPEPOWsC/yXMQQqDQAxA0atI1gbGWFG8irgYM6lG0MpES0G8e
 6d1+Rb/n2ASVQza7IQobzV9rQlFngFPfh0FNSQDOapd4QhtacrKoTLjxioYqGYv5IN/NJCqLcp
 TP/9j19+2Y5iF998GrusL/fBarXMAAAA=
X-Change-ID: 20270102-sm8350-icc-pcie-d27cae2ada48
To: Georgi Djakov <djakov@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 Daniel Nagy <info@danielnagy.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798901745; l=1953;
 i=andy1210@gmail.com; s=openduo20270102; h=from:subject:message-id;
 bh=f55K8tNvsTH7ASeeb6Wa1OO2sf5P9LsRBKo0Y3JV1Fw=;
 b=6PhPIirW5XgbZWWgtySRFYjq8g6GQ4IPnZgu1veaZkjvFIZv19CRCGv5kyCrDLhym+lcICP1V
 xsaVRuNx9EEB/T/7iGi9fGoOQyNy0gV4jbXRFc3inku6tRdBNpddC29
X-Developer-Key: i=andy1210@gmail.com; a=ed25519;
 pk=/BLXJ/3rm31bumQicp0btL7AGbOzYt8CW9yJEr7e+J4=
X-Endpoint-Received: by B4 Relay for andy1210@gmail.com/openduo20270102
 with auth_id=2098
X-Original-From: Daniel Nagy <andy1210@gmail.com>
Reply-To: andy1210@gmail.com

From: Daniel Nagy <info@danielnagy.dev>

qns_pcie, the port of gem_noc towards the PCIe slaves, has no link. Nothing
therefore reaches qnm_gemnoc_pcie in config_noc, and through it xs_pcie_0
and xs_pcie_1. No path exists from MASTER_APPSS_PROC to SLAVE_PCIE_0. When
a device tree names it as "cpu-pcie", of_icc_get() returns -EPROBE_DEFER
and the host bridge never probes.

The SM8350 device trees do not name this path, so the bug does not show in
mainline today. It showed on a Microsoft Surface Duo 2 whose device tree
did, as that of SM8450 does.

Link qns_pcie to qnm_gemnoc_pcie, as SM8450 and SC7280 do.

The bug was found and the fix was written with the help of Claude, an AI
coding assistant.

Fixes: d26a56674497 ("interconnect: qcom: Add SM8350 interconnect provider driver")
Signed-off-by: Daniel Nagy <info@danielnagy.dev>
---
Tested on a Microsoft Surface Duo 2 with v7.3.4, with the PCIe paths named in
its device tree: the WLAN's host bridge probes and gets its votes. On
linux-next this is build-tested only.

The pending series that adds the PCIe interconnects of sm8350.dtsi names
SLAVE_PCIE_0_CFG and SLAVE_PCIE_1_CFG, which are reachable without this fix.
The paths to SLAVE_PCIE_0 and SLAVE_PCIE_1, which other SoCs such as SM8450
name, are not.
---
 drivers/interconnect/qcom/sm8350.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/interconnect/qcom/sm8350.c b/drivers/interconnect/qcom/sm8350.c
index d92c26bee..857e51620 100644
--- a/drivers/interconnect/qcom/sm8350.c
+++ b/drivers/interconnect/qcom/sm8350.c
@@ -1131,6 +1131,8 @@ static struct qcom_icc_node qns_pcie = {
 	.name = "qns_pcie",
 	.channels = 1,
 	.buswidth = 8,
+	.num_links = 1,
+	.link_nodes = { &qnm_gemnoc_pcie },
 };
 
 static struct qcom_icc_node srvc_even_gemnoc = {

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-sm8350-icc-pcie-d27cae2ada48

Best regards,
--  
Daniel Nagy <andy1210@gmail.com>


