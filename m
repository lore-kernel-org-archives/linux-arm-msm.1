Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263061;
	b=tWvd92TwmjnVKhAmtuu+7hB3IhQTxQsUed7TExx4KbuKlhhfsvnr07lbqg4s9aW/lSUT
	 AsGwNHRFlR947JuytYuK9rVW7Du+k+w3DDD/TYk99+9JLkptYJ4HQrLxyQUeIE5/wSuPW
	 sV1jxYEdLYA3bGGFOmTp6VMfiBCb7nFpSqa8RGiLI/3ifSVyyjqMDRg1+VYt849bFxLv1
	 q0ZEPReBj9D1dKD21x2h/N3Pj4cPuZnvzzVhGuNnn2AAG78bmMxVrxlDa7xbenPHupe+8
	 ve1Sn4hBAxJwMCrmFyHutiVAOsORmdM7+g6zOIPaSZRrh5nCsDrJ5ENtxdrdhXLEkVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
	b=2eqr1buzxbk8lbXug+i/0N5V2d+EYZ3454ugzTnDjCYLJb9HL3F5Oz+Oxb2UZytXlKXT
	 9QqWhXCnNvXjxtY+4619iE5+WxILOjrl0eFNdcEEEa71Gz9fUJ6i3W2qgCas3KLRrBqne
	 6VEEKOJIQFy/SNEgC9KcXI4IhAVFfRLWk54r5RUUKENhpsTL6uwyKjYsbMcJ+mjAu5iIx
	 uepI+vCFguRAjmWRSrLdzzxwivDQ2uDeOzkj9siIUtjTW8WdjYh3T2xEtvfe3dduPqyTR
	 U9c7DX+LzvUsiOfrUJU536/cj2yVL8tthuQS8nszPXSZWmvY4uA5RzcHehihp0QqIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PoOgW8uM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hijq3dPa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEA1606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PoOgW8uM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hijq3dPa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtKC367554
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0pDHmEXYjgmORp1+CmHYXY
	zV8AsGOg+Rf77pUiwJPO4=; b=PoOgW8uM9Jdw0uXeDF+DjTZRrxr414vWSS4vIg
	mtlN1MlNtXbUCDcnPNs2eQjP4mcqplRV+q5xFnZQ8K1V73V7GgYNdbdSSUPH+zDY
	13HYjJ5qHSzN0+V6NwZivSA/Vqgp1Z8IHUtDw8m+E01XJ4g5LqF6OzogrmCLmtTh
	p0KQYbPxPn1jVa0kLUiy+bqcp8Ev9XoyLxhLDeTJn9Bo91xyPXrvkrXP7zNOJDIN
	+VaBhFSdhJ0SulzOTJT59ZKYKubA2+e2fEAGGshC9RKVmWFGiMf1ZHih4Y3W4gVE
	5BkxpJkmtK/OvJZJgJWp1hP4fpiOQ0BJjWcgWl2aANjx8U/w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hkpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:20 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210ad74fdeso65497276d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263059; x=1797867859; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
        b=Hijq3dPapScAiKtnvCbnQeuG/NXAlYX2SMifwMBjOzmLmcL7FVY12ThmxshPSOBQI1
         H4xrkFPTqHnCzvPViy9dRL5UbjQ+euiobWmJdpkOwVgPN+WVJZF3AwJ2AKihlhJdcowI
         Gl2I/uXYA11YHxnz0KY2MuF3x2fgRx1HcLlxsDqe/KQJI4MHU8YdVj2kFcwGwG5rleh8
         TvoPqUE4o39wKaA6udwyZlYKaEduqrvv8r6XYigVOkmKjLh0HyiN/QxH8OtJwkRcCwqe
         2xCfxDOdiguNdhPjVCZp4TgTK8PD1h+ruM27uiFEXVRSYjQF7/GhoagwuxujVHPtl8mA
         kpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263059; x=1797867859;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
        b=TTn08iE4SZlf5op/YuFpi9HFVuaxQyg4CiXCsfnLlULmau0ntCxCdCsr7pnP/GUw32
         3DbV5y2Vx/yvPX/WymT6KTQTKKuX7bij8vPcif+BSO8QK0K80u6ejzDqL+f4ck8oPbmw
         eXpT/SoX/9xt7V6ZJ3cG4OSXQcr0waHrhX9gsv+rkRyDnKIht/4SrLZYw6Yo3hS4pF3/
         T4PRWtnPbwP/nmttT3sBVObhhMaaYotQ6T+lh1KHv1kecGzlqQag5LpOZMUbdchQVhxR
         vjLapdooaLFSlblaakVhRgfYYdwKsgM/I0YIU55gAHi/C6mcda/4+BfFk08//eU5Cjsl
         7JxA==
X-Gm-Message-State: APuU4Z/GKgCAcYTTEy7pUxh2N6fzUKhJbokWdNcCWqzWEv+Ijzx52wzH
	W3ThFDtoBYV19daO6PgJOjCR7fIiyD6eKTel57fJHM8yA78VZV9LYrBifGpiP9DmRjjthz69dJS
	ToU9vikziO/RiFNW8uKC2JUNYsqkGOp43GUq2wLlqZGP99kUTOYZ74lLRaAwImclpB8is
X-Gm-Gg: AZFdTZcYafhBFBxmJdNzvlontUhfQC4wE8bEmTvSHwR8Pb0pRrxbq1VY7yhsIOBilyM
	j62xrPKP6HQghgmC/DAR/g2yYIzgauLxeQJOwhN2outiVid7E8PF/n3t7702Uf3XHftNGmeH/0z
	WTBvrG7BqO4tQ2emZkDUar6dUDLeX2RzIiTt7siVVZ3kp9Vdr8hjO0qGFhT6YrNoI5ji5PN4REf
	FHlWrXGSImkaBnmDAaKNI2tX6kETLg6tFtb9Lx2nxuYL1xxx5/Mb1mZXZJlnA/Dnc/cFxcIAn6X
	ybZoB7XhrtKPdtUKrZOWyS1zG4yjLWIrRDurS1XGYlv4qdv8sRigK0GVkfAWqhceT1dJsHntBrT
	QCgUBia1O1j8/rCSDoAXMd9AmDfnma96XXlSSYEm00V2LhjDmm/RyxUa+YezVxmxUW2rb3R9d+Q
	LIUoXA+kdq6yF+wZV6izbAVKQdzSa5xOGcFkCJtf8KaQ8p009t3KGL0rBVOmcCXrmTeBzJcmX5g
	g==
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr84452531cf.39.1797263059093;
        Mon, 14 Dec 2026 07:44:19 -0800 (PST)
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr84452181cf.39.1797263058670;
        Mon, 14 Dec 2026 07:44:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] dt-bindings: phy: document the USB PHYs on Qualcomm
 Seca
Date: Mon, 14 Dec 2026 16:44:13 +0100
Message-Id: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAM0OIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETd0uIk3YKMSl0TY3MTI5PUtETDNAsloJaCotS0zAqwcdG
 xtbUArvgfdl4AAAA=
X-Change-ID: 20261214-seca-usb-phy-437424efa1f8
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=836;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=E4iiB88QoAySIZTyMFAaoBfCGvlJin6iC6iasyffD6Y=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QFTVSgx3Oetf7VZKj0VLixPtq96LhFOPSx
 ZS3U+pPCsaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w/pwD/4ntOBDsuV81iwJeu2tyO1Eeah62eHwdpjmkH7xlhoJ+5jIZx1IYCoPZRtqfY4ROAmja4e
 dizQaHn59s2YztXOP7ZkBo0Xatzdjz5YE4I+Fo4l8AR3/WzQAmrityXqFyNPDfhd7mUMwBU8t5P
 Ow+d15idfugUpIQnexCrZELD4wl/KIEDgz/dr1aNGY4Hx/YpyG74d0awnlLuvfx3SGMhYjAf5TE
 eYhBScr/TndFY0AsGTHUorke3G9AqXiFl+kme63PSf12FjXxWASyfguDmGXkaBz7lrTTbmlVZEP
 unHfdPmj2G6J2rJoZ0OV80i+5O4+dzlmARKQNFZZYvVl6EbFtcuAOYFA7tPrFAEFi1XzHThQmHS
 jV+0wS9DT0mzn4RGc7yDt5cMOX93wri2LuJcSHL5AT6euxsmZoh+PKJW6c/IVKEvSdYORTQFHCL
 F+6TJN6/XPF1+vNtF/zanBbgEoazPBBx4DGzG2K2tvK2RcCoASy9+yCo8y6SBaAb13oqa4Z8/Bu
 LJTUCun1BK9sl9chkAicmZVKo4uF8o2ompkNcRPfLcMigB7x/vnEbW39i5qy78jcMBIegXQSjg8
 6IP4QpYEDvSzIQueIF1qpSMOxM5YqS4l0WjT1Glgck/DMDR6oqqNNpDMCh5SWG8jsQ21Pf6ofB4
 5bPloB72MXupL0g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200ed4 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: nOWORzSFr0nLwhrKw4-gFUi2PxTRM75T
X-Proofpoint-GUID: nOWORzSFr0nLwhrKw4-gFUi2PxTRM75T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX8BcFbHsL+811
 3NSQN40dUgzW5XotLwt77mifv/pS9TjOPcawkwpTZClRAHC31P034N9MNkHVUL5Ks1Wx86Q0uR0
 tq2kWcJyljQhXuEhZQmgLlgs1Ki2fGlOQ5eB0X3phTTeHQeOT7afXMO4vEaFQ2YXXT0aT+uplv1
 3JtD7SD6gXHra2/2jM4w2rPzw2aBlozrF7sqJBHMXIwtwgcU/SoBTdrwq6VCs7puDgW+WRhVWJv
 uEkyTRgx+0e6smvsF9taUSnmlDWB+w/rvpkrSEylKS2MBPbuJrDYniS3VYyb72XRUBOzocsGWHQ
 CwB1EcuNAQlvKQ8YkbTGQN4cxon/ux8Nyd3PkGWBF11FTKZL+egv8jBWFYfX2/bYyQ7OopvlNFi
 Hs/n/RWyHybwwa8cJLF3RTu/U859parMha1vMchYj3tuUh4pVGmvyylsVqgtSDy1gh4/7mgjl5E
 ZiKh+o3W2zQwupJQ5Ow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2Dcs/uqNNo9j
 kFMKSXxSWNX5V7V8MCtWyXjVi5Y2wO3DlV725X3/WAXBIuNFIrcYLJrcV5jBTw2Zt69UoWFBBo5
 MMoSdn8vtLYih2NRiof4tPG4NLjzE6s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Document the QMP and eUSB2 PHYs on Qualcomm Seca.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: phy: qcom,snps-eusb2-phy: document the Seca eUSB2 PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy: document the Seca QMP PHY

 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml       | 4 ++++
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml       | 5 ++++-
 2 files changed, 8 insertions(+), 1 deletion(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-usb-phy-437424efa1f8

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

