Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719589;
	b=aSj62wOD1w5KOp0eXOqmAoLfH7pZd55tzeP5HWQhOv59O8D2Szy822/TsYQaIu4YkraZ
	 cC402/uM2mt47yVqr8lq0nf63kLZVO9ixdi0nJPbBphHjDR0Mo/Dyw7h2A8d+OyhL00nV
	 F7wqqJz5YulZhRm/4E7fD3gK7DD9Q2DgnIeoCfCN40EwlcOu5KOkQ+VEW/64lJYG3tooK
	 alcKHsMqhR6GtFD9JwMM5NvVcwAOGileyfRRWG/bW8gt5l9BzP3XKLuxVQo2WwahsbQoW
	 L77CfpKmA6IGTbiN8hD5pp+graBD+FB9Aqttfk10Nr9fV3eIjQA2jYqg/V87PVAsQzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
	b=dEEjGFCl3z+i695EJ/ZluV/sZ8Xith5JYsBWDFVLtdNX39TEuxqvtOO91sIbH3ZCcFei
	 hXpeXIdNvSDCA07NDB5sa3BYscmqHelmIH3+R2Lw0Lyp/Sls9CvQFimoefQS16sQbWRsE
	 OcRBSyDW4Ynum69Mb1+4rZ9zZRWbnCT6OaBZ7d5VZPAnQRtPsEYodWPrYSSbkDQmfehjN
	 /k3HAgt5lRGtlYl6glQZLGeUCi6QRjWvwkJUaffRGzWr6KwOLQ8/UeKN5SQUds2nH7p3c
	 QCJNeBArVv+LP4oFTN7O36cpGp7wP0tpkvzWWB/Ba+yoh/He4uQ+R00BYLtz8LBJFbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IZhU/+lp";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44180606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 22:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44180606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZhU/+lp
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4068579c88.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 14:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719588; x=1798324388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
        b=IZhU/+lp63/p/MPva6wSp/VW+V89O04FAn6ygxWSK2l5EUyHYCyxWuFoTGD1tVzSJ1
         VLTvYmvPaLxMxpzeEVuLX8lLBN5d/dnpUwHJ/DQBAp035HPa+ttlRWv5Xrzxtqmd6qIt
         T+1wo+lKcbqv47LSqmYY57HjW6YbwMvSlQUuIXO/jtNA7cg1/t+9Ad2EttqAajAag4xF
         uMklTbwGriTm8RdXkfQ7Me/9n4WpxkuA+zxeV5fIo9LLkBrUhxCtkvY2K8xFRxyQLnXd
         I3J22pyMxBpwoeZuvifHjpNrYKXV3q7Yi3SSB8O8NOxBszWhd25kQvUNvUVI/dxcarGf
         XeXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719588; x=1798324388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
        b=23rwZES7SDYvgwXEzbwyQrvB5+Wv3d+zX4/xmiMYsZgG4XRNBEX3WI8/pMzk23Z2Kt
         rhYv4pJZazO8vih/sWjmT+/2aHQalJAsVDBHvYH6+/88dPF1oGMJQ3x+G5bJ4MoTP4R+
         FQWHVsi23PfYIaVEhEeHBAgzLgfFqUUe2WJaeLc4vWNtv1ezXsM4BhT/raUqgWZ9ATjl
         TSJTJkCKrexU9wRFDuNo0uiC8uqI/dN1MMtm5+lzFlRjf+DC61K7dbjdf0iUKR3KrQrI
         8LZ/ZCk2HRHIOTZGCy+M3sEUMGASqO37aLVax+O+A8c8BLKzQUp0ayw2QrEfMncu4UlF
         H9jA==
X-Forwarded-Encrypted: i=1; AL+hErHYMHN3vRKLc7Gi0gcr2VdEQjY5rZCiHGg0Pf6HZPyuCZw0fZ0LyUeRTfdEvrLZfzr5erWXjt2uzGlpm9zE@vger.kernel.org
X-Gm-Message-State: AB4q+uE+yMiAXcpJQusz2dEnbAWxyavpj6S+6ezJY+VsXjKJBzuYd9Mx
	0ZrpDCfi1ISH9PqRo30bsMjOb8aAV66oANthaE7AmokBUSOcycUEcyZq
X-Gm-Gg: AZFdTZcXZG8pH/FSm04pZ47FwZPWVT3B3N5UtumphAVm2L5UcNN8B4fBBsJ7+TdYUQv
	dLrnbS3zpWZyLWswLFZDfsZrUrVkiMzehPAMRRjsYhaJhSBAWMn+Jou3PHutda+gh6LyP24c6lS
	y5fkO1baR9u7cXrF0yAkFeNBqFUf56S18CWXDMDyvtx3Fo0vVlh7kEcdM+76YSGoBaUCk+2f88H
	wl4IUvd+Gxsc4AXpVa16pHLay3RVDF0FGyiMsewtM8cpN+GonQcKgI92QnOphJ6rQK+hZcRSLbd
	G5CaQ+1YgO4jv7pR0il2ZsGl74+5iRa8mKV8HEfiHkyztBzKkZo9WnjLTUS9S0XIvT39DcHiwS1
	YhUR/oxdpGQvj4yCWIJCNTSm15851K9dAu2J1baO6elC0+DMRtJyX3Rwa1DzWH8WTHK5jPiCRhU
	+/yn8hM9g84RbfZuBU4TgXWquC0w60w/wQ6fLVCrSoBZ+ybAvVMy9mntWMr2mSktxmKno6gDi9w
	92dclcpoPyVxsA/nHDU/pt77oISrImyPrYqfvvXmaWXb30L/8G3vgz/lPTlRtAAJYTdPpuCCOKJ
	i+OfEjX0o0Nf3R3jrVl/gqiQ59ybA/4NGTeiv+pYyXMsNFZbOA==
X-Received: by 2002:a05:701b:464e:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1c1502ddc09mr2805317c88.29.1797719588471;
        Sat, 19 Dec 2026 14:33:08 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:33:08 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris
Date: Sun, 20 Dec 2026 07:32:35 +0900
Message-ID: <20261219223238.1640076-4-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Enable the Iris video codec and specify the Sony firmware image for
the Xperia 1 V. The firmware uses the existing 7 MiB video carveout
at 0x9bb00000, so the SM8550 memory layout needs no changes.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index 37747a72b..180f962c2 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -591,6 +591,11 @@ cirrus,gpio-ctrl2 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/sm8550/Sony/pdx234/vpu30_4v.mbn";
+	status = "okay";
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_default_state>;
 	pinctrl-names = "default";
