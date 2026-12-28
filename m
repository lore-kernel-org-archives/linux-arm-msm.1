Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462545;
	b=NcZn63IcdHTHOh2ItXfE1Eeq3uWIJLoXl+Wk8ijmxKDcYwNxGfAxyC4mBwFO0/SA/WgA
	 YzRpJoECTPJm8JM0ugP3W3fpXFVusXsIUGE59sI8qMYj09fw10QwsFFlbA0X1CQGI1Jpi
	 XMalQcg2bb04Vcyhjd43u248mc2pxshCmou+tQ9G1ODuet6X91DkRWCT84QtYPAGFgZiD
	 8QYUyXRRRkvvP78VxVFXupbt30N8dldokZodDBC8G5eE6Y1EUjCYMayhspXy51sFid0wD
	 GsLeejF1jZSXF1tKWvz7m1fzdxIc6n3mHDaIEJTiScaXIoFxb1l2w285HDYD2w7HW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
	b=MbQ2q0WBQu5ZHaKAv56bgaQqD7pzLwl5moVnspJFWPuKj+S5NcaVTbLeN51l0+gOm4Ed
	 3MbW4mX7AvToHitl+QyKp6zBnoyRn3b5EgAp+Takw0pYUie7pZymK52sJ3VsrDYNMWRuG
	 YfjqFvPyKUjonIrPPOJeHPbTXt6Y/pErlxF1xJdyzEAQJeQYGiz3dVD5AwGx3NbIw+RiG
	 aFoxrI73Wn5gWU/pBfF5JBihTcprzeCU0Va/+KMN5rOX9OvcyZT8gMPKv0vKTVbI6kwuA
	 k7hppotuEh/KFMmoP+m+jJAMRNZGGqFzBKGoe81uc/xrJNvH5/57BJp94SaoZxuTxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D7B606A6AD
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D7B606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so38431955e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462543; x=1799067343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=FwtZQQhTbVNi2BQImDyIDnFa2R17lJeSbXLupoS5yToZ/Nv4fXNrbytzhEEQloLXIm
         h7EIQSlLXyixQizqlsvgUJmPPsO+xqZj1Fpm5Px7cMTQMrVlOp8OIanB2MyfjoO/iy0q
         VL/CIbNU6yJB4Vkve/6Mzd/Iu3WYLeqZMMMRUXI5m7pslBTqFU50IpkYMGo8jkJmOwaO
         YtQcilZhlcvH7NbjxThLvxwvBWciehJWq6wP3AzoyEWmRNszj0g2y5KTNaEcL3UW6is6
         Hv0VeFH3xRqkmZoiU5+S6CYfLTduvjAWmimKzYKmaSwMqJKtRrDzpK6HEANY5WWDvtZz
         Je2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462543; x=1799067343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=RX0sXql5sclsRB+sKZp3sdTYccO06aDMRiuPB03FRuVp2YL7kj1QrEkycVW3rFo2YV
         iBmIPxCMFimOJT26qGeEI+nS+KKAPdjIbTEtF1ZCBRTF0MftqmqNE0DZPxm5Zc+l9hbJ
         9Ar1J9uBZ6vCyJRp3rUS9KLZLVOnhrkizZUMrIDW8/XqMZkElmZIIOqRPO5J6sWU9IuB
         5zn8Fx8oSRd7GlmdbH2Ar0BpJufj3K6qi4l1oyL2Z9qkF3zi+jbaI7HK2urU7lyzZs8T
         yPjxPhkyFh5ccjuaRJK1DZ6j5M6Xpih9/UZUCeo7Yfja0zcaOE6rx0dh/O81CZ7Nymra
         Rd+g==
X-Forwarded-Encrypted: i=1; AL+hErEJ+ulm4MKqHR5LDqDLnhhheBeqh907MosSzuxxUlUXmT7PD8JWQkYLug8W8QKOVE0GdawBSE3yLWSMfqUq@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Y1WCqAVtlS6q2L1526BQ895tbiUacf9+T9ujvMpZfrIYQPPx
	Sb4gETKFfMUBpyLKv9iL67+ETwdqeQTZBuBvtUx2qakViCaGs+klIbmZ
X-Gm-Gg: AZFdTZfDA+3swFFNO5C0cBBi1MH15QzbaSowRTyKqlFa0InlcnkXbybO2yBDex0DFKV
	2L/FC0Z0DlSvpAsQijjmjFQYNrlS2QxpLJ5OJcPqkv+icTK/c3PXQsJ34TEpp2JXzcyWrgXwsOb
	zvt/08+WenxVz6J2OcTKcpA20gJ52i27s8wzssElhJuT2UV0TN/5GXyGrk+1xzKy7lNGFwXutk4
	L51r9nvPRuEpjMiaCtpkgaghsOseajkNJL1znsyc1yqBR3S5WPjnoqyUc7KYNTrzg10kOptZKMf
	RGl0W81zs8LprpX6W38ahFBJnmOr5a6XtDthwl3Jj31L3L8VvrSzLDxYizHAXFA2YWFpouDs+Bv
	rZoNWbDxmzlS7PRaRQ+KZIUhuqxYLoqh3st6KGGC1P+IfXASuf//zRi8w/z54vIcquvH6YdyHh7
	aLzhjxJiCZHBWwf457okUOVl4LWGIGWk+VQWhsk4dvi5owdbhJPDOeyD+UmoDmarEFG4b+NTQ/Y
	pLnk2+Tb43v5S1+2s5xQcSNho80F+GFmBGPAcuhDP1BzMVp2v8za0NpzbYsbGRq/HtVMPzhUl4Y
	ru503eVDHbqfXUC+wyNAH/GdL0N6ZBt7nt0iAzc7o9b6Y4DZzrekIdSJou/WiEae29yBNedvgtk
	0E3oljwYhrgNL0guIcWLjZKYLQabkNyj7VB0ERnimGHkZrr8poE5zVQ4UmKUE2AQXpFn3PfBMHS
	YOjO5YLBGmIPiPCtulX914b98SVRdaSBlWFmV5B0C37lahIYgFYZX/DXI=
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr296584855e9.17.1798462543110;
        Mon, 28 Dec 2026 04:55:43 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:42 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v5 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Mon, 28 Dec 2026 13:53:56 +0100
Message-ID: <20261228125528.482525-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v4 https://lore.kernel.org/r/20261224164554.970498-6-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-6-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-5-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.98.0

