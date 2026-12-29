Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572208;
	b=DbUiyTadYHhPejkuUbHPksA5EieKaTCmrOvh3m1XjYfrtzI2Vfk7XlZUp+ZJIh4OvOda
	 SIrgeEGEBXDY3YsSX3nBdmfxnWCvjM+ZKtIzOYNcy65uGtfAf2SaaMwgNaRIUonKwIop/
	 1mTKZahikErNzbjKZxrBf1sFrgzHfVCJHXHamBS8yMuiviOGV29pjAV12ReMUg5UPZWyw
	 rQ2vqdgS8T9jLDJTtsIkff3+n81MFu17g6cZkIKtZHgf+y6F7dYbgwZuPe4xvGlCP0rSO
	 d9KbWfudSa9p6Ev1nnsV6qJ0thTXAU6Wo8iAqcb3l8HPI3U1YeUv/Xg4BznWh1XGxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
	b=SIn58FKxJ4Wg148ngO3dHlvDQfJEV2MazUmdXvGQFbv8t6CD5bJz6/P7FRaPfkiGtUyD
	 Mwfug/QALAdYvC2pnO0qAFyUhP4PFjBqHBr99/SUi6TvszgdnkFPJ/3De217fRqU6WQcB
	 Y1cBdmV1FM279SKPL7w79nlzt4MyY/M6yzmI4jswLiwoFxjMsIglvIoY7ThhQt3743ysd
	 l+Bj05UHe/R/6CkzYVlusIi4wm80m1NSxJ0S+9YPHL0gLBmx2QZoaTAHUU8oDd23aVwCA
	 +LsBbFXUHJGeewH+YL9fkmhSVHKhuukGAX1N+Evk/f7GwDD28BquLVtIwDkYm5MVb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC892606A695
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC892606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7321702c4f9so3618462eaf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572207; x=1799177007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=Idku0tuK21ihAaVdvI9IwtgO255b6XMYXjDQtuDpwaim6NbHameDkHhhR4L0dlab6F
         mOe4Cvcd7IyzugMOGNBQEB28l2MFa3FCt4Y6icAjF1+18lxHVway1g398tAW6C0su7a/
         wGyaN8He5luD9qWnvHB0L9uIky+Icy3n6Xz5BAF9w9ZRwrc2anGFWTDvZC4FNltNzPc3
         U/aDC3L+GSm2h23oii26drOU4xGNHv6iy/KbS+XlqAAMXe59sb6Up4zl/k8wlbDpNzXL
         oJAp2BuNPeZ6S4LcqcDcw6VSKHSV+pqrFyOdZLcnMSL0b3hp7GzL5mIds/tQRa9nOAlk
         HgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572207; x=1799177007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=IQRsgVkhnz+cwW4JQBeq+da5TEIfnryo7suaHNUVmxiVyplO06kFtAu4pY8jqy6kea
         6LfivomUr1F8M98REBvkBgrnv4a9noOguHEBKUGnAhgIdmgAirTWj/psq8a9BWKm6LAU
         /4SBgdOjuwlX8NKbtElgE8unO+hCR5/SESNdXJv9gcptcBRzsL3VYqD1320qLvbJJcA3
         1350rPVJ4jA8CQqqX5lmvPLssGQPJkTtTq8t4uBEOfobUl6ZN3/CVRSCZgHSp+thRoWE
         ylusU+5Ygj/EaE/estJGsVhHHS/7tVrUui3NxQzxFdOLWNk2hLEHM0meuev3mFjCPzem
         nREg==
X-Gm-Message-State: AB4q+uGMJb0vA4hWiTjrVhnuEGplLsYe/hwY/2N/JiOHwWtY4ZeDqQCM
	VDxSrNgW5JUAWjbYKREohbTeyg2teX/cs4IThpwvqLpGNl0v41lxRyXn
X-Gm-Gg: AZFdTZcy3pb604Tg2Z+B+5Bp9GeKaevBSzGjxnY71qNJx8wrNdg36Hp/HppIGdiYKp8
	2bCsn/fQv3E9GUvD7grD+d9orlhpkOKoEKXFO07tdgu05Rzrwzcwy9PN0HzvQGSYUKdF01PLTib
	XLZK4dxam6js9O75uoviyKQqEvd+ssRRvLfCs1j5aHuZYjRtIz3PAxzm6+LYEoT0eNcnqChAgJm
	oGmW4xsbNwH7nBqpqCdqK7d5svs+GgetHCudP6d6Z3gGxcUF1QGXEiL+D8JHdw4YSrgQxZGKARs
	f30byUqM1OOhJQkG9mFp/e+JpYY4VVtAP5of4B9J5/SsvAwybADSLwZJMP+pa/xLnyYxUbnvMCM
	IOhvtrFGFs/LqZzneJn2iBN5dgPqqlIODT6k6uj5UXmBlUa4Q3jXvZKUlNgPAot3l5EFXGof0WZ
	rI8Hof+DaPHEohbOjZ3g/xxSk6TdUikqVDAg1+9j25RdqeORqJg4GB5EEcJ6qRsV/u5038JTtU5
	4ObGLm783aggwVu1sjDv4Cfs5e1SKajmQxxeeyD+1RVd2omxZ/NaYrc8ko1bcpqqugQSTW/plAK
	1JPlJosk9O2as14wn+UzliNA9E8Wy6ly1VBT2BB5fO3KgSV/R/1DqbBqb34QY83ngiO03kEDx8S
	LyHWUlDLqNIMP+6k19Fw80r92aXH6BJNYMFfy0A04
X-Received: by 2002:a05:6820:4df7:b0:723:9d30:4f8e with SMTP id 006d021491bc7-7396a71dc5cmr14866453eaf.13.1798572206531;
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS
Date: Tue, 29 Dec 2026 19:23:20 +0000
Message-ID: <20261229192320.30-3-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The camss node requires no performance level for its power domains, so
the camera does not raise MMCX. On a ThinkPad X13s running 7.3.11 or
next-20261229, the first capture after boot then hard resets the machine
and nothing is logged.

Require the nominal level. Capture then works. With SVS L1 instead, the
pipeline fails to power up with -5.

The problem was found, and this patch written, with an AI assistant
(OpenCode with Claude Sonnet 5.6).

Fixes: 5994dd60753e ("arm64: dts: qcom: sc8280xp: camss: Add CAMSS block definition")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..83f0cf0c9052 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -4583,6 +4583,11 @@ camss: camss@ac5a000 {
 					     "ife2",
 					     "ife3",
 					     "top";
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>;
 
 			clocks = <&camcc CAMCC_CAMNOC_AXI_CLK>,
 				 <&camcc CAMCC_CPAS_AHB_CLK>,
-- 
2.56.0

