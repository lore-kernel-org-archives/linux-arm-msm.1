Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355756;
	b=Qiv/Ly63d8s7Lh/3VdvIC8/YxXQnPYLqlyFInvh12HSg+bKZPcwcAPuYbh/BSgAuKS7o
	 GCp8WnNt8J2NyYgTmiP9JzjS1FVEiExUdzPQZ3WPDcU5b5HGvTzBPrhEZikdhibnvseIc
	 msgeX+CkG9444J6M4PDfPQyg/A9Un7dR9on6ebZ0A4eksM9RWSisQqrxNuBVerZwboCUm
	 tEV5BpVfLOBlXX2iAtFSogHGztRRwtm/t7ZZb1vUXzxacgLUQo4YewrfFeqYDvBCx9VC+
	 N+QM5TeRFKCZa61mYZT6Fhq/mTmjmqlGdKZCot/R3UzsV19wGaHtPS4BefLi2M1hdDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
	b=xRQS24aYdruCKC1Egl4EXzhyutCpv9tYnSLKpLWPSqEGIACp/jPxx4OpTL3ub5WIIzWU
	 kdQ6AdBuWv7lxIdluVkU4Zs+YsSDmCeG8YVwD/YuGkrizA+zDnc4EAwAYqT6dStzkkvBI
	 dmSBrzDp/N383hvIzfAR2uaQOHGj5doU0C0LLmGZk5no6PwSWNVqtXv67b9D22o5BpTdA
	 3yb45A0Rv/fJA0KHTjVsCcjpsA1LGzbjQSB6PEmvmdFIVVif/DCuJlJtIA+kZwqMc/rOf
	 SRNLWGcuDxd61atR8DYqKaDCM9ah17oNdlkyFdOwETqnfDGqF0621S/wKPNHOPortoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/tyx+Ez";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16CD60A2600
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 07:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16CD60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/tyx+Ez
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso37659245e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 23:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355754; x=1798960554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=A/tyx+EzsiCItI+mnMMuoTw/68KYuutt9EwZvoeZdh2qnUc8JmNIX+D2NCZAVAL7LR
         jOHk105fjA93G68X651rfMkmAt+mK2AyCWoXfUxc4jz/Pzmi7Dm+Jp8nULfRA7uwK1dZ
         mCGqQ+2f62Zf2PEyHqlzJbO9w0AwopXYEffM+XfDrvbDdKBmHqjegCqUp7cNecBpWUup
         ZUfYLNJAV8HbyINUfup/1+cwXgzrN5n6zjZkNlKen7m2NjlrJ6t4o18XtyC+w0O8l1Jl
         Dj52D6x+cWqCVzzhPid46rqZLha4Dl5HQrWZ19rw/1mjmS3FqQejKvlhuS7ikcoYv4l9
         85eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355754; x=1798960554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=F968KJ33GF6Dt4AVoLPDrg3bxxEZ98HZK4Dhxw5U4rYNO65NsHxXe/e+KlGuC0IPmx
         qeQNmGL5bihMdiAleYeyTcpf/96M6/dDemv91LfQCiOWvxgCXohIoWnlz3BhOq1WC3Ga
         z/PYUZ+2MslwrL+CcQAkNSL7vOhVctp6L0WozoFzN0P+BTR+lAiN2+LNVw6n3ii/6Tu4
         HnZWf3Xk2XMsXnzBM0hOtGC7bT8uBW5514iiq3higg2Z8KDYRaNtjoIjSD5foKxvn2KS
         7pP4DHIOoMxz4QAXAoTP35TblN4POnXNo/v9DYmco6rGrPxyC+4GfLQee/deVlcQ4a9Q
         WKWQ==
X-Gm-Message-State: AB4q+uFaWJmHHjfFR1xk20l5Jnr58WvyUAv5e4bBcS/zE6Esek9kpbeH
	x3XaWMcOkrExem1xOVD97BGnwT+JGd1jsIQ2kDwHXQi+wFryTQrR48dEED5E+JBS
X-Gm-Gg: AZFdTZcdCxQeovjcLj0nSmrIDEjALkEJMyZt2JKXc+6pZQZWor15l1o/q1etfk3PFQX
	ZsO8d8hxVHcDEKpOGxlqjS+Glil1WEb8RlQF6psYXR+ezpX+T6LwxM5hynvMz5KnZ0owAL27tMY
	Y5UD/2K4kn34FzozqsPJw/pvOoai0irsybKDEW9fEInDomyXSaLFu0O57yvlBc3AoLkc0yk8SIk
	WwvcLm4E40k6VAMor7v3HWetUZ8TSg33EzIx1yz7/zNZ/dZV3CeFYaDDGUIaWd7tiAFLL5eId+q
	6CJXEotNu7RKrIQH+HXIQUedEKoVuGqfwiRcWEW+fkwWAJsVLyhivKTn+9rKTgOFQNbkzAUG2RR
	cuD52E+cEtb0QV49d3zS5YCgy1IxQer5mQvJnMCw0V+jBbmGvCovSOCGSIAJC+Q9uLuRYorP5sY
	lTk4Shrvmj/3WeV209lOFQdpioUrL+SAtPf8oNM6+5dXx4Nscw91P4nXFlSZ6+LUt/J7x4VE2Hb
	mYlT7uhSVGQcSLzo1nBPyoMiFuMHRRDLsB28cP2gsCy/FH00Kyi+eVpfyPf5ixxeRh2gxX/H7lN
	7lYyxRqbVQJy5/XXcyl0AyV8FuwxSo/a5KwxNEL4St/TJXWV4MT6XuEyVdQh+alFIyY9UIHIkDB
	+kk744yUXUJ+YCApGfHSQ/HL0s2G812Fl7XG+xUCTR+SN
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr245048395e9.17.1798355754266;
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 08:15:43 +0100
Message-Id: <20261227071544.11513-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Move usb-role-switch from board files (sm8250-xiaomi-elish-common.dtsi)
to the SM8250 SoC devicetree, matching newer Qualcomm SoC dtsi files
such as sm8450.dtsi and sm8550.dtsi so boards using the default OTG
dr_mode with a Type-C connector do not need to duplicate it.

All other existing SM8250 boards override dr_mode to a fixed role
("host" or "peripheral"), and dwc3 only uses usb-role-switch when
dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi | 1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi                     | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..98326f5a1dd6c 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -990,7 +990,6 @@ &usb_1_dwc3 {
 	/* Remove USB3 phy */
 	phys = <&usb_1_hsphy>;
 	phy-names = "usb2-phy";
-	usb-role-switch;
 };
 
 &usb_1_hsphy {
diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

