Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451958;
	b=5eV/oIhWVKp8THG3Bbv/wg0GPhI0jkbiZwSCimaOD3tZz/xhh7nThVRBEsxogu20PtrC
	 2JFBAhaguMTRck0SSenzux3eXXK5v4mQHo9uoDTmIvvLHYrQ0yw1dhXckUpWs6a9qlURw
	 8UNgdsYhfS+WfwMw0oB2eOSYuEsveKlsig8T6musg9kej/fKexZtshR7sgkutTF/BDoNX
	 rp5XSwYy4BE1fUUZzbusFK3HUdT1GgbrwXPy320xao400i7hOkQr7xm4hE46YPZ8LmmNY
	 qcwoUX21v9nbf6b8HSuTrZaQd8jri/kMHXjXTt+GsyXzyc5s7EeG7gC0GeuOcTvwo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
	b=Z+4dWeZsgpkrX/ODhKAZWp4scn34UFMZ9VplmTRyTQ6fiCeCvT16epbsGaoCLuBwXjrw
	 7yNLA8/Z+N7WgYo4QeoQ/CkKv0z5i+z/8xusTgsa4g8zTm2DltUEd0J+v/1dW12pUCkYz
	 nx5ztRkp5gYqtlrdNA4qZIZjJ1BjxBS1jsvI5EQ5vJViR4/0x3LfYHXMw7D2lhphLg4al
	 2etWUgct6Ctn4ROlQYAht2suEdoei8neb61LncsVkfgGJ8vleudFUYL9k4+T63qaAewmU
	 W8qRtxvZBiatPnoJcIvLLM/Uf4smhcsypv5cqLvDJe1GatrUnbH5WFKK+u0MjV1Qgqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIJ9YWGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f681AsbB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553DF606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIJ9YWGT;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f681AsbB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pIRJ2618352
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zrM1U2taqMVUI8RXgX4jd4
	MTXimI3Qm00ld+rrTKQmM=; b=mIJ9YWGTSr0yUq7mXgSHc2T8rpBZbCD4jOYocv
	HTfYGTTvInDqmNfahBxn01+nDS8Dmd85xsWX0mUd5u1tif/oiSU2Y+YaUTx3Cr+l
	fDftd5oxbyQDSVgmTi67EONz2w61ZLyrJv8wPJb9U4Ff645xYGN1tqElnpzdgufC
	MZRbGzbOrR1oDpKy0AbYuo8YwxzkNPSsaWxJFg0gjYdvhLkBshIlhZGPoeFqKlrk
	e6ugTYONrZB4L6sYcf8GytCXjGUSG9pw6ijW9QGMCgpM3vQ5ufHqYeJds94D6rjD
	qVh2m+d7c1qP9EDBtpPO4kf5D/peVKImQF5RTSAkLAm6julQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vrjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:59:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so3920036a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451957; x=1799056757; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
        b=f681AsbB4rtwsz8pYYjH+rWIaKHKmxBMNh4bHqTltYhl10moMsT+UVH6xDXRxapXCs
         uiQir1AAL/g/UbMiG/ku2WW2l56A3Qi6wyM9L95o0JjbxvojVizzuc3GVAV/JHruHUKD
         UzZvrYrLpLrPO2KLjxQ/SysMlYtsjVh1vY1ub8IzoiLUtIPDdQFB6CKchGut6b3Zn4js
         Vu7vE6gi5aZTC0HCvkAfiOo2oVX7/Y1o+orM2BVP6f4rvY5ylzWy3/fL6bUj3cUQCZ/p
         PeIssD4MBsAk1lUMeaYGzxkXOH/xsIbTR6sRWgETGPOqHxa1q/XM2MGShA4VYo3vhUy6
         39Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451957; x=1799056757;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
        b=rvQeRm6b8j4K2E6BNpSJOh4llJYh3UGr04prak2ylDsjcDpvpIpXmdq3lifV0aArgO
         5TrW5iiUVTUCmNT8Zzk5RE/+Uwgw/Bc/nZWYNa7lnVE4nQQZYEN7FM0EmeD5BpY9eIOz
         NpFu73lBZ1Z3uuRQMtGweTf0cNZ01dZIASI2LcXxW5ACzYGWdaApl1oxQC8eg4C4OFBX
         9vNlhvsgg6GO8zIXd5hTijrt8H7TZmyFi8u2P8d5jzAfjZfpOVZRNKvY0JTY8TiH593F
         aN/m6e5cW4/uNe3C5jZtoSf/Xgfbucvvy/DeSY2CmyiuDmVrO+REgATgbSaOrl+3s7e6
         gP5A==
X-Gm-Message-State: AB4q+uHpV64Gi+DD0U5zFFA9xM04xmrVL3r9jW5JsHQ/vydcaX2nxQOW
	9D0YSL13/liBrUw9QOC8NKAfuEQX/VmalLE+Mj7l6aLNej4pUv8OC+LOBtzAYI0jcBgps8uUJSM
	R+dqyLvoYeskp3ag4/BpS6tKnyOZNkSIGVncpV78EAZp4m7kkbL5sXcFTUe4v19yaMTo=
X-Gm-Gg: AZFdTZfdj8QvWZS0ejf2eqIBzbHUIgTf+J1uFVgbvSPk3scJ/oBfbWZmGfsN7R4WngG
	IhWpeEDz1a/DpP/pyCwq750wJKkR3LBAQ+htylIkFC8axSfuW7EqqTaJoSdSWYMuoQXDvx5nYEd
	NOGuwDSqwRAkAWJYc5m0/scSN7qNAJ4NBYE6myFA+cdnNBsG/HYHoUADa1tMhSICT5yx0RMTK2W
	S+gE2TA1CYgAvPGTd6rHDIxCz4tuwbddfikjtFxj3fCvu6GQnZvDQRvjChA8nkmTqWQklakRWRR
	umqaDwLFBfkKv0KctI6aNHm64lJw/UL2USbRFjbsWr5VwViaBexu28245/IrSV+GnUgtw8ljCMU
	qEmCE1cE7GT6iCoxqouz3yOYOT8tHqxkLziByw2BqabwtA+kAxuEqHxn5R8tUYe7FRU2yZQVQSC
	0P215T0BN64bjqKg==
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr11002579a91.20.1798451956851;
        Mon, 28 Dec 2026 01:59:16 -0800 (PST)
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr11002572a91.20.1798451956274;
        Mon, 28 Dec 2026 01:59:16 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:15 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: [PATCH 0/3] usb: typec: Add wakeup support for pmic-typec
Date: Mon, 28 Dec 2026 15:29:00 +0530
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOQyMmsC/yXMSwrCMBAA0KuUWRtoUmitVxEJYzLqKLZDJvFD6
 d2Nunybt4BSYlLYNQskerDyPFXYTQPhgtOZDMdqcK3rrbODwRj9E29UxGsRmVP2cufg81somO3
 Q2tBj58YRoR6S6MSv378//K3leKWQvyms6wdgF+ILgQAAAA==
X-Change-ID: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=1686;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=o7tOEUodn7QpIRgkIBVzRonmOAaw65ITmK8riX33PIE=;
 b=uNMF+MK5C/PRhehPaAwpQnPAKBS0uaxbk92SilvgOS/D1XgDg7vmn0tNwtp47e58RWbfiaV0m
 MYLC4b7SnyUDORJc8KL9jBetqm6VA/8qGKmP5Ixf8evtuUNEtEUIW2c
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b3232f5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=5DQnSytGUZgGUODXr0oA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfXymJHgeRsZoae
 hu+WZh8iHi0qa6ctm/wW6gIDhtWHxmi9JwHp+Ru4VJf6M4IcSfpnrDNylxWkIoRJrudxSibHJzP
 HwccjUxOR5KiI9M38yeLKXFl88Qv5SQv6FpTDl1Le/qkBtOrCFefMsqzlCJYUPwPJQQrF/Gf09a
 Pblh/IohVvkvwR2ZXnu4iUBDDy6B/zQYDwLV5jyY7T5h32jCpxNuJWvPwVWi1PRpMHd0Etzsc+o
 plra9Vt+wBmHLzhF94TNPmJUBfI5lls3JVnQqnX4UgznLWlf15KWHqXyEm+mw4Jk/7mZd9DGuyN
 UVQtOZO27s92KSyBYyx5RJJk5GhfoHWaDubIaaW1MudmwOtpbgCP087ci6NC3aGs8ZXhOM0Ttsl
 zhJOL0QYemVHWUgKTsTx3P3KRTBev0TEOnjky4lRymkFzYHB1f/BeC7N+ienoXMmGbH2dSz9Lpr
 a2A5RaMnt2Xxea2SDaw==
X-Proofpoint-GUID: e0CZY5plltKWUwX5WuFLTSOCdYfCrnGC
X-Proofpoint-ORIG-GUID: e0CZY5plltKWUwX5WuFLTSOCdYfCrnGC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfXyFLLuV+ll7qX
 GT5ct04lJnXTY+EMm4YQORPLGdBBwNCvWTeQ9NUvJLPvL2txJUQm+UDzkuyH88SgHxRhtCP+C/z
 hY0afs3dpH4GYldydI1aiKrM2xrOvmY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038

This series adds support for waking the system from suspend (s2idle)
on USB Type-C VBUS and cable attach/detach events.

Currently, the Type-C port IRQs on Qualcomm PMICs (vbus-change,
cc-state-change, attach-detach, etc.) are requested but never marked
as wakeup sources, so connecting or disconnecting USB cannot wake the
system from suspend.

This series fixes that by adding a "wakeup-source" devicetree
property for the Type-C port binding, wiring up
device_init_wakeup()/enable_irq_wake() in the pmic-typec driver so
the port IRQs act as wakeup sources when the property is present,
and enabling the property on the Shikra CQS EVK board so the board
can wake on Type-C events.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
Rakesh Kota (3):
      dt-bindings: usb: qcom,pmic-typec: document wakeup-source property
      usb: typec: qcom-pmic-typec: support waking system from USB events
      arm64: dts: qcom: shikra: mark Type-C port as wakeup source

 .../devicetree/bindings/usb/qcom,pmic-typec.yaml   |  5 ++++
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts        |  4 +++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts        |  4 +++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 7 files changed, 68 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a

Best regards,
--  
Rakesh Kota <rakesh.kota@oss.qualcomm.com>

