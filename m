Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711879;
	b=IqXHWqiAJBiA5Kqyk+/+TfPs1WQwgoDbXRLlNFpWG51XIQOYzyax8XVYLWtSZFQh6trL
	 sXfWEuWVGjsS7WU4NxeSgOXkaaNvjaALFQtFgeDWAK3iKKIdnkGf8/YQezy2iaXUsKUFB
	 aAtvYzKhFUca1Zl5KHbIQHo0FP6kUaZ3pIEaT+EuHclG9y9oF3HECDeuI4gHyZl//gE5R
	 owlCydF2e2+ALf8skrQLiEBGXO3+J4ciVRFcpRwbnt5yiIjRhB4tg2Nz80uVL+/D/3Zr7
	 kk1SWpLgsv1P5EwCQ2j381ZIaLP9VW1HsU4NCfLfXRze0i9wsk7u5eEXuV7LgImn4Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
	b=FlMHmpO5G7fP6AW5+RAJwunK7OlxEnc4D6HjwXElkYPHsqFWiiqzTgKl4PB23ZFN+WSb
	 LM3LIQLOWOVi/NjYAUMoL8hkDnJXp1vJZEmCAeBEElVpWBqls7i56W+Cp0NLSD3A3B3Qq
	 mMuO6Af8tvwq83QpXHO6CUw1OP3HCAL8OmlJ9FYNbDywuDX+Qg8viv+ltJ6fxnLry2yi+
	 wN3X/jfm7AO20QD/290rduLMxUpl8VghIEKUYgyS2XR0V7ck1dKLXNeCt4vLFbELT+q42
	 RPEEsAzBMC8Ee4qXXmnHpQfbIwnCDVwoEmiS0jB5j4taGnBdiPOGCbUgOjPG/MkmQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHBg7BRr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5G+ef1v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D77606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D77606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHBg7BRr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5G+ef1v
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VXNv1357987
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qytoidfkvzNKvwA1KiXMk5
	d8xmEhujF0AVU6SZaeAoc=; b=lHBg7BRrZpzVb8F3wsCHA+7lwN7c7BPyl9UOuc
	Z0VhKWhUOtf2d2mMa/HlJF8KzuDVTIvrCht9AcVIZDs+flANULIEeyDKbYs4jyw2
	xVJd1CZvmvtGrSrFxt5yjjSyVDrQriGtgVF4nqWc93KHXUy3dWvKPcbPRhgaGExC
	YahUf0MdVIG5Tf2GypFOWGCWlhp3kRMd/sEO9sFsIt/yZbphI5xnzPa8gN6Wh6po
	8v/iSN22xEi2uz47Gt52JZNyGK2xiU0OSembDmjl1qzceFbDxMt4faCKrQ5mvBzl
	z3E7RFVoBEbhN/8zaTTzN96SH5MrKz77s3ioHoFXsntlx0MQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kkmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1b324c797so4636004a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 02:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711877; x=1799316677; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
        b=P5G+ef1vPyhqV9QXMQTZFAOdSY2GIwqQYPVIn0yHIjZMA6/m4ljoMoeK6xBILl8YGU
         PAURIC9MJ7Uo35X6c3ObRYry0HxLqcBPxeNds/vLSfrceB9ez+5D44jVno2csc0GhIvT
         mFhKOkEhDkF+AFELA0icKvnmo+gTuaGBRha4cRne3GfZq7H9ezDZTXCi3JCJQR3bFs8/
         xhvub88jl4XvCxAZJmxcNA1VKpyqrjMxZhlHnjvMTA4awUIOpMRXLUGtJP0gk5IGQCZk
         NOkxMhNVTjQ2mFwA9h9ab1JaJcw+e9nX3MelAZAFeDR/uNvogPo0CU/l+fCs5otU8Cna
         lYOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711877; x=1799316677;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
        b=HOxQ6hnEqGrwoMZ1n2Xnt2JKL5nzQc9LZXO9nCTcrumFRB835SPdo4D9SurgMDPeJN
         op4P/gnT2kCjpt67DDUE3UbbD0lgDmdm1HswhydtQVpWkF7+vvPGMh8X4t0NPogBUxXJ
         akFSJ6W7eainDz3PrDSp1FDHG9/9bXrBLnLI4CJ76lSjKjR9FXcwPFYTT8DZK3xa9DKB
         rzHAZODi1bBEtZIlIpcqjN59vrsrrc0zRPYa3CfSg1Kfn4IlfppG+oeyDsGYUDkF+oUy
         4lk/0BWuWeamPkueYiRfBLjl2/yAX8uEQQjB502RXhU9qDWCVsZzIbQbD6fcGv5/t/Db
         xPfg==
X-Gm-Message-State: AB4q+uGuDQuvV9sizJrGrOiY4AkVNfWm8T7+Z+sjU+Zb/qfD+AwhzC6S
	IdVmY2ouXNTT/rZuMf/cixDgmPNtnI8jZ2/QscKv3+BMFhUqV3hwK9bjbd+CP+sQdyBMSIAZaAk
	1mlQr7gfhiTssUJCxdRAxSBMaYUdP5CupaYNcVGDK089zwGoQY5H9Fi3YnqdvLiilaUFJBwXYfp
	MF
X-Gm-Gg: AZFdTZdMSQzUVY9iCsYS8iCevesURnrJmxAVncD5o33T4K4Gg6THdUIkSmjHkLJ5ny3
	LAK5ubLmX/SH+uUXL5/lD9oQKXhOiB75n/uNkSuRZv0IRzls3wkqGJKvsVz6c5vczm5bprIi3w5
	Ef3Mduf/KLQeRzdExR640SzxlXS0yh7x0QVdOuwX3HX2be4m2e5/uj1bJl4iKy5ePtb8ibTEcOK
	oElBQElxkrOC2sjdtfsChuLT/XDVx3s1uMQ7ETwrbw/V+dhRWEdds2Pp878U3/U/JBxOT0lef7x
	HNinpt7efVnzfTZRm17LAyaPQ3K2XpPwgjHUY3Sba9DGj3zZ+mLZqqPuVLpYl7RHnXediceFPSt
	oHMrzwnmyhYfNFvu1F71YjKe6mbxHsF2TEAwPj5N5Y0t3ted+PbHcc+Sm3MKVvqSKP9K2BUfgXH
	oPlrOEC6shqowXuXI5rSfu/hfKbamGKVov08B48GZw8WCLWwDbApXi6nNpIpa4UYlZchvGDxoVZ
	gu78dI=
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr25164355637.32.1798711876443;
        Thu, 31 Dec 2026 02:11:16 -0800 (PST)
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr25164331637.32.1798711875912;
        Thu, 31 Dec 2026 02:11:15 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:15 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Subject: [PATCH 0/2] pinctrl: qcom: Add gp_mn pin function for Seca TLMM
Date: Thu, 31 Dec 2026 15:39:12 +0530
Message-Id: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMgpNmsC/yXMQQqAIBBA0avErBNUqEVXiRC1qSbIxKkIortnt
 XyL/y9gTIQMTXFBwoOY1pChygL8ZMOIgvps0FLXSispGL01YzRLENL2FWrpVGUd5CAmHOj8Zm3
 3m3c3o9/eA9z3A/V4xhNuAAAA
X-Change-ID: 20261210-seca_gp_mn-0ad5e20b15ab
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=858;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=yuAT/S+VOlzvMVWNOC42pE8Pb4sd4QHJWUgRS4fsDig=;
 b=1DmFzfpLRTgf9iaBLCSZXq0ifkZHzutJK0MJv4wyAovOWm3g9vH9tjRl0UH8VNRL2VIacgtVI
 EVWG+SLRt2VDNQ7iMGnGQSNEtjm0ZnB4TnvNoX08/JbaGuOTytDRSry
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: hFEPvPwqwybtUc8zvA1EOJugXPzOBbqM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfXxqDluVLtxw2C
 UsbfGl8lOV4ygRUpoqR2WXArQyzku76p+OjPn3Q6bdTcv8PzY78PK0oupyPumQJx5myQn7UuonU
 e1fGgfbO5gNDWsR4Fr8Y6ZdqH13wAUk=
X-Proofpoint-ORIG-GUID: hFEPvPwqwybtUc8zvA1EOJugXPzOBbqM
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b362a45 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zYtkD4FSmprNS6VERUAA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX8qMo4FNBRmHC
 lTPXmpTa3vmHmXkV5W0x/07y1eCDbY5lxqIJrxdBknHmJO8tWVhmLGJrvko4tfhUkGFdG65SqS/
 l5FGRbxtH8XRNpufbswbgA9E/EB/Dpt1+xLjhLTGLMWvKasqrD1zNXnz4Yrc5GPFX+0xkTnI5UC
 gABX74RAqcNpiz0Pup9T1KZzl1f+evK9eQbACJX3kOV/pADDN+T5ExJij0ulrfgCkEqqi++2yKQ
 XdYFh12+moaAM9S8Z5G6UBOaQmf1PwHXMO2ps7QxcraULRhWWbJC+T3VAEZJpI3JLVdGzbrAx7M
 1LOrYa7pvVqaookh5d/QPExcreBY+615IaoPGjX6hfvW8CR/XZytkgMTpClF1QIpjjKDfDN8GsH
 mFqfchN13SCCDlpwIQR2Dgdnrby4vfPbfq1oQHER6T+kcwqCi5cu4Lgytr4Qh0iHjv0f6H5kWJd
 eFgsAjb1Jn+j99KJdnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

The TLMM on Seca can route the GP M/N clock generator output to a GPIO
through one of the pin's alternate mux functions. Describe the function
so the clock output can be muxed

Add the gp_mn mux function to gpio35 and mux selector 2 of the Seca TLMM
pinctrl driver and bindings.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
Pankaj Patil (2):
      dt-bindings: pinctrl: qcom: seca: add gp_mn function
      pinctrl: qcom: seca: Add gp_mn mux function

 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
 drivers/pinctrl/qcom/pinctrl-seca.c                           | 8 +++++++-
 2 files changed, 8 insertions(+), 2 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261210-seca_gp_mn-0ad5e20b15ab

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

