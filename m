Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908925;
	b=Kr71l7InlmMH2vemRJytBZke4W1NG6vilwu0rGfXnlZ7GhSQItV8EGg+xYqpqpXgGt75
	 gqoL5doRPd5XEinRmI+LyTxAauomvS2Im5trS6z6vN3bc126A6YLZnu6/H+3qmsk6OEfD
	 o892XND+uFjhd+l6yssiTEniTQHneapkVt09LmOZo06XnDq7oRWjy8Zi2gTizZUo448Re
	 dOJtK7ok04j49bwKzuala4xpG+BPdK33+5ohMDaxJEWGFWNt8KGnGMm0DFJ67hWxf22iK
	 fkwchuKGBcNFASzEPPmrYHW6jC0OnUzHgqTOPgicSaHt6xUZyTWMPk1GlHF9iNutlOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
	b=qGrYN/jhmrr0QkTx2IGJR0RnVtsxMEqxftKRAmiTvmpVJX/XFKZ5jSngRyLs3lW6wIqR
	 24e4dXnMh1wIxQpnuRwfh+whei1tmd/zR8h28WArB0TPMDCPt8x0Z4vSOyvnxay1DuG3Y
	 vi0jOOc6nkubepugbtXzQYzIFtrX7cBj+pHo+zUJxbiBhSrHOObpDeYGBbqQWHGldckQj
	 lX1ci+usXNhWXBhRfp50VKQGOSq3XBQbFWSDnHu6oXx3a9lKBxdgf/9Xy2mgWaTfQNIWQ
	 PeJdw3hvGDvj3mGyJGoMVSXvrhjbcwy2MUmMifukE2pTuDD7cSrDmlCXZm+j0JQSb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZlD+I5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlgYdfH+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B3D606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B3D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZlD+I5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlgYdfH+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACMK1w3135625
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xzFKnHc0sNb72MYY1M219+
	0+CgOLDX6xySu4koGmx0w=; b=GZlD+I5aI7LW/7COGICN29belnLxpqi7bGO5+B
	FHWYDima+CrlQIxIjF5RomchtKqgS2FAGov+zCSEX7TSgIltIecvi/XaeE6BjBgZ
	zfovonFF7VzdWqVk4MDFyIbFrAtWzhk2t/X8t0YK7FVQRzb1NwLDcEcPOYuL0ddJ
	95w+ReW2S2YplgbWcLBn+p791Bf1X3MEppTKtCQjBFZ8yw9EyMmEzFQgXBmvRCcn
	+OxlOolYXt94y0uMhXHLxAQ4QvUe561GdrkG3fSI0NbzGAuNRIcj/uxadz+bhsEt
	k0wI2NSVh5FhYeMy3g5taNH8zIeukXk1iZa7nyEl6MWtwD6Q==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb524ahb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:03 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfb7ca12so12265786d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908923; x=1797513723; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
        b=UlgYdfH+9f3yNraHjiSty6Wj9ODGsthQ1uwgq9Y1OtbDXBv31/k47J/ePzxVM/HuKn
         jdVj0h0tWEDP8EH9+zIwQJYfd7BgB+4tBtF18YBEZH8WeUZ798HKlnyTb9IoX7xfrau7
         4cQIYiZZa9ryhiZbYHheGgA/wVb3clfSxW1gVE73ElRhecxnk1mb4yjizSvF/4Ip6oKG
         2w6o3zEwYwuJwW/Zr11JErlByYKNkPddJ6zGdRJTFkczasKtWTvY7xFhGQBaCwcnuiDr
         NpjSS9+WpF5vaMXBeUFNwdPxg1QBRzUJA7k+22cPfzNnILx2kxbZFc0/01r4ATWkDn4R
         9XiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908923; x=1797513723;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
        b=VETUdCxFNwP79X7jt5Og53dsEjrdoTUnnBfnRWuL0Ef9E+xcGWtwuwHPkRRTdhzJWJ
         /cxgbYO60gzf11Wrmjknu9fFap61f92MiERbmBiyA6maButB6sILz265Vvy4gUw2Run2
         cGR5GSXZAQAXGA2no/zUUi2iQFkzrTludKOhmm3rfIfxxzhp967MgKCUdX26tpP/FWbb
         TNZ5Tr4a2q7fgvFIM5F08Jmsz6ig/hXokOKZ+9MfF1fudt50cjl6FnRM/yzZ8i+HpbNg
         9E1pkyb9sfP+oPK6N9Cv5MILteAkRm1fyL6hAPsUSvs/2eGy1B/ove4cuApkd7Szha4V
         NrxQ==
X-Gm-Message-State: APuU4Z9bve+yKirQM1GfZRtPVK2Y89hYmCEAuwYDRkfx/xZS461kKqvt
	D/1xUR3Y+vZ4Ui/KO8tiVCe4/PryDOoFV1vLU9rO3MnP7tLv1PuJXcghyVObtSnoV1btjXSYZMR
	uPbj+hlk6b1nSSLAYDWUSQEjfsRq+Zn3Vv7qnJapS1de2gz7Z284s2uvtUXIvONlmTPAk
X-Gm-Gg: AZFdTZf8QdbEXJmd3n7AiQdpwr1jJ0r4rLKGqA8fdDHGpkwP/h35i1sm8UGaBkePko7
	KI/kb0JEUvQ6WubL143YXueUJgKl5Q6zIomJIzL7355En0ZuYtGmmxP2x4aAOy0J+HOG4cZXqDP
	4DYohIUK4vdSPUBmxKYmntAkgGblPfDXbBFat/oemfs/dk8VLYcatwzQk55HUeWKVzXQ5pLQORl
	bTJEQ0FwU1H5xTqIMtb3tw3k3Hfb859dkz6RA1AK2slWn/z4q2w0TZDnfhefJuUB8haKmTBnZK9
	xFQPqZOJ9Fa1ys9SlgqqUXFDdRofxiGLijkxpYrfvU8nPVvASkgi43ciY3r5MSxU65b9oAc9UAV
	G4ns9GtbAy1JUlt5BbEpZL2ljs3U2gijRq1HNIRHSHH/NB53gBdfWkO8ny+clyg1khmEnWeaCGc
	VBZcTy/uvGG+mT9soHzlmUjAI4qe3RoGYj2Zgg8CTDsgPhRABA+aNIt0IAZIFJlQ==
X-Received: by 2002:a05:622a:4204:b0:55c:840:1303 with SMTP id d75a77b69052e-55e7da3b97emr87681601cf.14.1796908922878;
        Thu, 10 Dec 2026 05:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:4204:b0:55c:840:1303 with SMTP id d75a77b69052e-55e7da3b97emr87681021cf.14.1796908922341;
        Thu, 10 Dec 2026 05:22:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: use the SLPI SMMU streams on SDM845
Date: Thu, 10 Dec 2026 15:21:55 +0200
Message-Id: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHOnGmsC/yXMyw5AMBBA0V+RWWuiE6/4FbEopox4pYNIxL8rl
 mdx7wVCjkmgCC5wdLDwMnvoMICmN3NHiltvwAhTjTpS0k55nCgZV1baxCnapM4sIfhidWT5/G5
 l9Vv2eqBmexdw3w/NgKjxbwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1597;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=txUhGAdBEPswJ0R1Yl1MQfVgU/Hgme4C7OPwyfmpP7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd110E/8RyhKse/5ual0Ebi62e3m0MjftWR/
 lPTyCWA8PKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqndQAKCRCLPIo+Aiko
 1emjCACLaMX1EYNeq+o6HwhM2Q5P8lQFBYt+DQYf2oI/JJShOvOCnWQXucWOBje18Z2TsjzzKm0
 4vam7MzKmCRGIO4Hcr9zc8iSnpzJZKYrf1GInzuZ1tyTKZ71yKRD89E7QubvZl5ur7I3H7ket0e
 upyhSl/ffsJSzalNY41gjHVH0kKkB+SfA+bUnc62hFtnHBkGLh2Z3VVUUK2gQWmtU6E+nDwpcqh
 PIDFpsKLRNMemXccthmjF593jDp8dhMvCqyKeUjghaaaNyna7uLLos6bFG6HIfrHO3c1J4N93Ng
 g1mRYuOSA9Y48JUsuXUA/6uWQ62GGGIpYesaY2aLr6IGgJHs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 9S5PLeepOzRU0ozY1luhbXyQwTdMCHzy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXxKX60QNBqfzz
 riR2feQMqTzt+0tQb4x3ztVmOf5bLJskscx56V/kTpvcdMagflEx3Ieoofn6a/NxepOUMXhid/h
 hXMQDP5GRN8r3rJjoiTKh6qYj5xxz/CWU2f+mLkmAXn71ZR4sU42o5nkFMnoKLrdMdJJa84HjS0
 eEhp35LDKJk983/8MIXkmPmc6Ll0N5fGfAqNn7whhuQVlI85FIeTEzTGgacmO0g06hv0rKmYow4
 C7Jidq5DFIiGhqn64DfLHtxwcTKs7gQhqGmi9mcz9iPIYwN+E3fiGUJk+kq9XRKjDGsZIb3Vsqk
 zEXp2WYM7WFCeMsjnYAKdMFL8j/1dZfWoENk4A4QT1W+HJeKJHq1JA67Zta74Az9Ie8kNbwGQ/r
 ikaZ7fRFjD8EIe4bFQp2gTK/YUwLX/Im60VZTk1mjCGbbbTOAdIEzqqm1laO/IElAniF2LIUSRU
 UEjXl8TmD1hNexJrdmw==
X-Proofpoint-ORIG-GUID: 9S5PLeepOzRU0ozY1luhbXyQwTdMCHzy
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1aa77b cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=e5Eg5IiF1gLcA0WnqlsA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9YljLs5xHZrV
 M8kIkr9+npRPQVINUtBmtkn2/kql2AuQVA+mFvr4uSllRSkC8uzt2kbp+KaKMCbjojQDc01P2zo
 Ht3qCfcSVsr7NdHCJRFiUkrha4e95Yk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100053

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32 and up, like on later SoCs. Unlike the
other DSPs it does not strip those bits, so the SMMU sees them as part
of the IOVA. Patch 1 places each SLPI session's buffers inside its
session ID window on SDM845, patch 2 describes the compute banks.

The DT patch depends on the driver patch: with the new DT and an
unpatched driver, buffers are mapped below 4G while the SLPI accesses
them with the session bits set, so every translated session faults.
Please don't merge patch 2 before patch 1 has landed.

Tested on RB3 (DB845c), with each of the sessions 1-3 used separately.

---
Dmitry Baryshkov (2):
      misc: fastrpc: Place SDM845 SLPI session buffers in their SID window
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks

 arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++--
 drivers/misc/fastrpc.c               | 49 ++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

