Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728846;
	b=mwQvJFWIYuEIHOIK6744FQxkFSzlA99Uxivg/HlzWLZFcNUTVKhA4TRQGQUTGku66VCQ
	 92wy9cX1qNsJrgEZ9FrZ4ppFpRGbnSBkE2qADP/LdRMc58X2hsMWn8oahL30/wOyIMYVS
	 hF1KLwxGzn7Dw2SNJjmN/EqFLgIY1inb66EjSIuHhPaOhxN6DYUsjzKry1qKKSFUfeC2G
	 gSuYx122jRRDw8OhHrGynOFx2jnyvpSW9ESmSYsKvfNZo9n7w1XhboQRckyWLd9EtDdyW
	 ij4esAaxRIvh2hx/QFgQxl76PRjxbTvscdkP8WWL9rkZ/tf1WtI6ktfWo0mNSMKyr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
	b=1LtkUvGAKX3qGYv13Rke+n1hOEhQ3SJadRbyVIlg4JOsPYSddV92iRyPGnKMUJ+SJWPo
	 41S6e+W0IBIT2VPIKJo1M/I9ORGGNY6HYeFZXP/Bfi8fa64idFE6L4c0HJPK1jucWNwrD
	 jC6NRXodO2l8erFRjnSbH2vvKSVz2DguK69iJpFKAV+009g2xZNFL6JkKLaiUnnsfJojC
	 LPL/KZ2ltH0xvxi7HIuJ1yzNk5Bpb1BH2NL+eM6octrh26z9Ae97L0sGKshwHtX3DKjxL
	 gtx2qSppBYDNf4p7Q3lOjyTZiQB1KQ1uIVq4dRlJZV5NY/7SOvkZLtDyxrytuNicdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OB2H9ERj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNllQgwD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7261A606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7261A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OB2H9ERj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNllQgwD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCggLY1029628
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6JCepWu0PowlM7Iy4MFlHL
	mXNNou6ruP0NhS3p/D+wI=; b=OB2H9ERjjDQPnt/BGO1VG9rrChCSVHp0NQSNbJ
	lhCPKvYlV/M8AVFSegYZFSZ2sTJNRF/I0JT45uWeG18ywkn7rcN1xRiCGt+RO05r
	OmYtB/rWC1rZPYeLnaDA9oBx+pywmDbTJPNCXPnNOX7G4e/jAHRear/MCl3GxA5F
	jObRkRYiaKvLXh78rqGTsk8YMj8Meofvc2RZcyDCteoA0q33ZXkm3rAUCAa2K4nT
	NPZUUYhTkif3yV4Gaq6ecwdR01Kx9RlUZRyjt0cQLhWgbOowA6bclmSZ13YX14Wj
	iuZZbXk6PbPIVp/QlurpVB9eEPIOxm7h6N+93L0DGLRCuRHw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxa4eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so1096996085a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 06:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728843; x=1799333643; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
        b=dNllQgwD9AzBCIQ3Yuq0uF92uaWQV41tao0XBAcZbjIyUDbv3fybhdWQhtnhyK1g3e
         LHcrczrhSijw2z+x+8VknJTwimRw2SyUb4h6OJNwEqywAV77ypKTKYmtAyeIsa8/0W8f
         ZtpmKSY0ayouIgwiUfh0PKU8KQbo7xjlGkl3ngd9OkVsxLg4/6k/a8/R5Us3kbjFh2gr
         zbitIZzEChXqBXJz0eY1IBDt8sPaGmny4R0nswm/CkWEZBAG9+Rjyst4i4qsDGBSD6pw
         1KKI9LUuIWsaPiKLmAqAWWbFBy0kSi8cOm1v11gWeLwBfCCm2XIalxLoHsFQlZQQe5U/
         YOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728843; x=1799333643;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
        b=2mYn+mH28vVgomiz/9diqnQrqpp/eQKPqRy0Mx5fqvS/ROtAw7YXOa9TWyEbmRR3H2
         W7JCRaHeudT9iwNiXKQrfUdTXVvk+wN/zFmkLnns9NIRg7Bn4aO33bD+Ebn7y1DalhUn
         OKMliay0mfh6/6FDXODouNsQIk/R+jx8Z+tIYNTRIlXmmLnaOx6FILKHXywJgY+JDyNv
         gcNDEL9gw4GC1jvg/l/+YghCTTg2G7oeR0DUnPiceOI39chSLHF8cvlZuRqZRUJ4ChhB
         Bxhn5kLhBbTjJ4+pf9nF+89/XIy/tYwiOnnc8a59W6cgrid5XUJD9J1d7XGfSNNhU8cv
         V7/g==
X-Forwarded-Encrypted: i=1; AL+hErHyJ7IzSl9Zk5Z14DoP1dgnX3KBMmjTmlINONHN1KCnfqig1hqLGnyGc4LDuOD/gUCKFYz+RBCGB9zbLaDf@vger.kernel.org
X-Gm-Message-State: AB4q+uHoq3nZgfDe1wBrfu2KrSv0OmKuNwPQ4INiopYOniJY2Swd5pGd
	QkaPIb9NrewqvHPjwK+S66cZtIaUyHGNKoxb2TE2lSqO3pdGPFfpdmC7aYaD0Yjr1VVLDPubyVZ
	n20tSG/SoKbIHOge/+iy4vU0pNx+C5oL0aNjeSwbqu7vgnD0AE4IunqznwEIIOv7htrPu
X-Gm-Gg: AZFdTZdRjIW3EeBaRLxAxZZZFM9Ynh/v+OSKJrHNtMqCut8rV0w4w8s+RFLCNfFgJyF
	oEGvUASFJhIgL63sVm4BItyeaonCYQhwx9JOPIL8k27tGnQlBMWgT4WPTRNjz6zMXNlDzagw+K+
	dp2q90+H+yF208d9C9S9oVE5+M6zxmaq9K+B9+i++Tjv+gaU/rk8v9RzzZeIzVy99Clz3duz6bt
	HZS5BUiCfqvtUcf8CGKz7oHd0iX6Ifr2lKa55ZkHwPB0U87lIsjgQp2gRR3xzKVecSRw2vKV99+
	1EpQ/stesqaPGblv4a3dZ++gY4kfX8y5gDtV0SWOFSeT1cH/8ywZX2KxmmI46yJaSYtZsvPiutG
	gKxrNUau6RJzfrt4morVwbS+u//domKJJnngr8gZgHUGSlAFNB6MzX3Yx64sT7vN2TTnV0tnukl
	Ca2Qn11scAV3rgfzf6EDdaVpuHWSfp+FgZMiznTE612nB4kM+Sn2bTjYoAqbH+Gk2HXEBoYvTd
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr3221821385a.69.1798728843489;
        Thu, 31 Dec 2026 06:54:03 -0800 (PST)
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr3221815585a.69.1798728842839;
        Thu, 31 Dec 2026 06:54:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Date: Thu, 31 Dec 2026 16:53:50 +0200
Message-Id: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH9sNmsC/4WPS27DMAwFr2JoXQX6WFKUVe9RZCHRdM2ijhPRN
 hIEuXvl+ADdEBjgcR75FIyFkMWpeYqCKzFNlwr2oxEwpMs3SuoqC6OM10Y7OfJ4jKGVAxNIGOh
 KHSYZk7ZOpajQtqLuXgv2dH97v84785J/EOZNtiUG4nkqj3fxarbcfx2rkUoq1C63vQX08DkxH
 25L+oVpHA91iPNr7yp4W+or836AyIlRbiGaT03oc1Aa/dFDMjY6yDr61AbrdWhjdC50Cp2HKnv
 9AfyrxgUfAQAA
X-Change-ID: 20261215-msm8974-hsic-chipidea-9a1350a90e34
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2626;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4FwClv/0yP0MKXefxL5O8iqXOfngsu3amCDIVCqNtMY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyBmSQ/iuv5QrxHBaydCahsi0i/eFM5TK4b2
 FBAaOGhnUSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZsgQAKCRCLPIo+Aiko
 1SNTCACeb0/ZxuATzA5BkYiH0KDoEIM+ajpnGC2NrrwRBoRYCHmwxHI1in/WuF2SXECGzrc7rB0
 E7R/K6iwITWMEaCZhe2xBBNmD0BKmeXYYUbb0A60B9+EcYU9o2LW+kAhG1uaUNMKRoILTBqVGVc
 gwOGuY7y5YcCEVm5KdFihtQNUckjp+znO5KFJsr8AbWTTzfbPbR3UWzc6yEDjiO2vq2Iq8AKDB4
 yv3yFsv4RJBYwxUBD38iJMK18Od/+NcIOPNQ57TRGBSyZ4vtAO7mQSzqE8gUhZy/xxGxY3/qakl
 Pvv+Srp/yfLLmh8wvQ3Ys7PkG2b53cQS4TmHJdSaLM5e9FGF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: vbuLc1xF0gboqPCEeuK6D9v-uWljvXeQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX+9CPhyuVkYNM
 ftn7AfbDVzBb8uy0M6rn49aehX2NKQscxeNdqzb58egoq2+rwvkBEbLg2W8kjRV50E6WcHbbC8U
 Qz4PuOkWyOlGQ2USLijqYf3ovd0cGi+JNAvyddhiQ8bY/MiLCumPtH2s1xH5V3X5W8oMURaAGlu
 WaDI+B42Id4VGh9XDZQMx5lF81b/f6IJFbYWDTIfulBYbBKEr19zO3o2qqV4aWUsBa3OpeBvTQ/
 PDYDCgsn/z02GVJVhaP04kUGTlr1QOo1KSpZosAUX89HTzCztZ0AAmiJhRuLmuOAa/QuPk5m2oj
 KxmxCzy7UaeZJ+2QjOqxOCMMfeVeN25MyKGQ2EqctrAqx/k5O7Mc7Usw+Kfh8x319v+T3sHvw6N
 fxEVIbqgOGdmxio6VfDOmLrMbRPSOEUNzYx+aelY8iefxl8Cb3dtTnh8U1VItL5lPArKEdM34Ma
 MyQ570SyJIk2RG5KcEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXwzzKv77/bqOt
 46Lf1RWHloqvNXGWdFcZejlLp1zDAFLpjLWCLRV1NkBI+nn/H1a55zCqbn4G+zvgIMLzwvZHvFd
 HHH/0fpiUAj7biEkhAd0uF2TmtEEfBw=
X-Proofpoint-ORIG-GUID: vbuLc1xF0gboqPCEeuK6D9v-uWljvXeQ
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b366c8c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Omj28KKpZ-FVR-s5TiMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

The HSIC host on MSM8974 is a ChipIdea controller with a dedicated HSIC
PHY on the ULPI bus. Bringing it up needs a few changes on the ChipIdea
side: the binding has to allow the HSIC PHY as the ULPI child and the
VDDCX corner vote, the MSM glue must not let its power domain be turned
off underneath the running controller, and the PHY needs a hook after
the host has been started, as the HSIC PHY latches the device connect
at the moment HSIC mode is engaged.

The patches were posted as a part of the MSM8974 HSIC series. Split
them out, as they go through the USB tree.

Runtime PM support for the MSM glue (CI_HDRC_SUPPORTS_RUNTIME_PM) is
left out on purpose. It requires low power handling for the PHYs, the
HSIC wakeup interrupt and restoring the controller after its power
domain is turned off, so it will be implemented separately, for both
the OTG and the HSIC instances.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Moved required-opps to the top-level properties, disallowed it for
  non-Qualcomm controllers (Sashiko, Krzysztof)
- Checked the phy_calibrate() return value, calibrate before the OTG and
  i.MX HSIC setup, dropped the else branch after the goto, fixed the stale
  dwc3 reference in the commit message (Sashiko)
- Rebased on next-20261229
- Link to v2: https://patch.msgid.link/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com

Changes in v2:
- Split out of the MSM8974 HSIC series (Krzysztof)
- Dropped the asynchronous wakeup interrupt and TX FIFO patches (Peter, Konrad)
- Fixed runtime PM terminology in the glue patch, dropped Fixes (Mani)
- Dropped the NULL check before phy_calibrate() (Konrad, Mani)
- Added the required-opps binding patch
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (4):
      dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY as the ULPI child
      dt-bindings: usb: ci-hdrc-usb2: allow required-opps on qcom controllers
      usb: chipidea: msm: keep the glue device from runtime-suspending
      usb: chipidea: host: calibrate the PHY after starting the host

 .../devicetree/bindings/usb/ci-hdrc-usb2.yaml      |  8 +++++-
 drivers/usb/chipidea/ci_hdrc_msm.c                 |  2 ++
 drivers/usb/chipidea/host.c                        | 29 ++++++++++++++--------
 3 files changed, 27 insertions(+), 12 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34

Best regards,
--  
With best wishes
Dmitry

