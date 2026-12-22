Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975010;
	b=DhoilH1XtY2hc7mKcyDHRWizy305WGHylzd/TjKg8oJXRCYTHWcNwQWs4CgO/c5zpfMV
	 CDj/mn4rwXJQzLwWM1r1orawrgNBWvcVD4WPS3NMrS4bObFFsILbefbNW/EMO0VRFcD6B
	 lygfoq6oRc5lbKtCNPdz9alOAwB3Fih8L7OGpV0uUPj6Wxb5UlrGVNeML7+F+W9NiYa/L
	 CGqpBRwXD00Kpz64jjTr615rwjQ8vXh3Bpxr8cp1u5E7U8bmflwdpwIhCivqHhEfZvJtN
	 e6qZfXl63Ysx7LwFpQFr/lR+1lXRaYdnfRxoivFcizMRvj0nwR9sSvQ2VHhtdQsmcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
	b=r72mhTiZ9uOHdG84u7MwcneA/mMO5RgithyWAlyUTumsp2mkQ9M7lZxqlwVFaNaGxD/S
	 ZaPEJtAuj8Q2bjzmQhaYokF1ri4IoXUI0br7C8kAjdRW7/sK0Zdpo8vePVwmPztrh0cpf
	 0qW+zfhouPoqA9+21bBArtYrf4d8d16kT5qOhbf6Alxp3yiwUMgoIDXL2gh77zRFO64B2
	 mDyTBAfM1JA3XUOK1AAOUlT5AgUGCJbBqphdlaPc/mfo2/YrNFoKdqPJS9wS1HlSz1aJa
	 k0Roh7aJ64qqbJFuWrxWoih1XfAZoKNRRtPaZ/uoh/cBloxX+dWseObrBhHEU5VRtOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26608606A33D
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26608606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso1400862a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975008; x=1798579808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=laceGLcxqcHiZbN6RBUxbOXBlBN42qqHXZqS6iBBtA03cvm5sIIX3hV/B0SLoYTMgH
         /PBxyWZ8NOwpJTugwYKWDo1PBuAnjl4MYd3zrrk8/meFOTx4Dis0gQE8Ho9oi+dgqufF
         OCQEnC2P/0D8KOtymg8ImepSkcRkyoy16MEUhsv28Zww0EFpm8ejgv0SKQdNTwhpW7Ug
         vEuX20ftuscpvpKlg8C/lBqIPUdxS/AkEoedXB49Qr+PABv8sedk5XIi3VUfH6oROelK
         XL6GkKJXOsmXyST7px19/eVqdrzdGc7LnKN6/FIoUxOpOEv21Y7XpedTlViI+8BAgXjs
         Rbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975008; x=1798579808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=BqJ8C7fiTWkcrByf7bwB/8xhm+Yr9hJQZd3lkdyABSmdgmLpsapl8lhrCMGgkY3Alb
         3teQN0vsnmD/9p2RA3R3iuha8VrqmngLOJga2814aQHSWOrFqUl6lgmBSkM1jp3XW55r
         9D9/n2CzySTUCWdJgVDT6jXtei88FnDBnRD0HFkI5YNrT8pOYjkHjtGVDwX2n+kgaAzs
         +4ta8o3MqyCovCnfEVkY3XFCpARqsUae+6rXLhcZ5MYf47k7jnw8TnkNl490LCdhr8/s
         a4Y2XwCKW2znkHnMyeVSuEsiLNSNw2WrepBenqc9k8N97Y3RuQxCh1PyF24GyzhAWrUc
         BmDA==
X-Forwarded-Encrypted: i=1; AL+hErFx2LyqJleSJvNCQU+gT96f2qVB9F43q3S+LE9y2qVohOXLJKUPvfG4WEpz+kPT8VQlMBSTn4VXJpYQ2BPx@vger.kernel.org
X-Gm-Message-State: AB4q+uFRitRXRb211pXEOnAw+uqOt1mevlJaplImXp64UW36Tx1BK34H
	PTUM/oH7H0QBiY4RcQrafAkQkxs6uCHkAgbupvJ43sJXDhYc0kM2G3zKZctOQYaG4Q==
X-Gm-Gg: AZFdTZfLfYcsBFd0DbFkFL+xVn546DMzah+zSsHw2vXKFl1+nH23v3RobtX4GvdTkMr
	fi89U8l/+bRGPYz7/rOurYKJQqVU+V5RQOANu9E3V3DQkFCwSOhpu3+0kUN80y/W78l+lvwD/kN
	ktGPmZrhq+SMO9wrNPVIjgw30W0E1aZ1ikommVvjclhYeszRuDbMIY7abLH9+w80X39ZsBNj/MD
	x0dpRXjojVxse93M3ffg8qRL474vlHUdiFAHylO8f3dYG8fafAcVKRPcr/A8uD0b4jm1K9BQ3dC
	/efnP2ieDXIIkK61mnmDukJ/rM+GJ+wLnkc6Dc9dS6yHxq07VkzqEDqvKlqB537jq5AntnArLMt
	SMCFw/NFBmiiMV4YWUM4IUPI3EcMa4TyqpaHGwajsiPUVJKJH2ctJXp1Z7VACLUUIodT6ezqVip
	rIBWUoULqJFNZVgt2rArrycesj4mZv+cL/tZVpUDLZPcXqvuSafQjQVhLAHXEwXUlGMuBhgn9t/
	KJgctHxkq5gfl1o1o+EcX1KFshlZcw2cip6JlkQC2OqEa5NXsap0D2TStPDTMAsIRaoZcAVGe9X
	Ofzi3CTFBKP3av59HB3OKeUCsb7NAnAhItZnDD+rbuIEMC/W//VPN64fjiV6X3+6Vfzjsmuxygi
	W8HMvmyMm4mCzyjhhkxiMRJkuoNsKkR7ivlqQYcbFVT+XC+z5dRI5Ct9FnO3jkFhkq2h8zY+7nj
	8mtcWdpVO6P4cbcaLgN60azrGfsIWKPzaif/0JcIJlRzXquxyyE61sp+mQ5Xc8nLfSv09jbC9uZ
	tpRjaAYn1AxVUvdPtXFKIdjreVo+pljRhiVa3OWdke1b7MVvGzuBW3yKkndAXK3v1OWcuaOLijN
	bCeJxR1/NTbg2WTWWgpc0p6Fk0uYu9rrta4bzPy0rFnklvuimSlb
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1877054a12.18.1797975008479;
        Tue, 22 Dec 2026 13:30:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
Date: Tue, 22 Dec 2026 22:30:00 +0100
Message-ID: <20261222213001.1600696-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The binding names the USB3 PHY PIPE inputs usb0_pipe and usb1_pipe. Use
those names as fw_name, so that GCC resolves the clocks through its DT
references.

No device tree passes these clocks under the old names. Keep the global
names as fallback for device trees without the optional inputs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/clk/qcom/gcc-ipq8074.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-ipq8074.c b/drivers/clk/qcom/gcc-ipq8074.c
index 68c080d49154f..d8f3c87b2a80f 100644
--- a/drivers/clk/qcom/gcc-ipq8074.c
+++ b/drivers/clk/qcom/gcc-ipq8074.c
@@ -929,7 +929,7 @@ static struct clk_rcg2 usb0_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_0_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_0_cc_pipe_clk", .name = "usb3phy_0_cc_pipe_clk" },
+	{ .fw_name = "usb0_pipe", .name = "usb3phy_0_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
@@ -997,7 +997,7 @@ static struct clk_rcg2 usb1_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_1_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_1_cc_pipe_clk", .name = "usb3phy_1_cc_pipe_clk" },
+	{ .fw_name = "usb1_pipe", .name = "usb3phy_1_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
-- 
2.53.0

