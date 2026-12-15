Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343292;
	b=sIC6u98VpvGxvCcnB7mwYJ8b8yQuQyR9RuM0Ocrmy3P+f+dyZ5C42LAtucyFL1Qufl1D
	 VYzCaK7hcwHsMsqsZMF5pUovF8Zl577DwBq+Xoi7+DKeBVrwvKutu1qLIDxaops34xl+x
	 4T7SakQrWm0/jpi1heZH/JwHIdT8FxZd3uA6rqcMuX4ziRexSC7y1DUUSCLrfidyHYD3S
	 Cgsm+qD1xqHx6JXRhHRgMXi10e82QL50AUWfREfKpdikpCE7y7Do8wweW6/DkJ3wCkXs8
	 n1b+i6bqgBpxUDEtYjQd3741x8HTElbjep1aqR9DGx4/wERMEXKCaJDTeTsrxllBXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
	b=FMk7Red/BoP9YlK3emp0rfwSEejzGRzPSDxn87i5zlWKD/PG00OMUMKLouX6TbMxSg8N
	 cvXRQfBe0dYQDSpcKyVUHR+gvGXlMtXBOYlVtql+Bc5ZGEho+jYIfgoromRJ/wfwovFeH
	 kKRMxQsUhU/SlD8YadoOARbN+Y/c2FLZ9+jdlHLiU2u05aSmTH0DwR81W1UKrqVfsTtbP
	 qpTgb0SfRXxK+GcpLpDT5J7vxOVDgCjIkHRn1+G+SAdQ7xzPkgyCuxw4HqNtHkOM2t0P+
	 Eg2HHluo8eFBy4HRqFCDFgZ8XVoREcfrElYZAsTwh3t+YWWdzGTl7RGRkv1jK2pxDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeIgNrUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aojQQ1Om;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A13606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeIgNrUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aojQQ1Om
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Due2602872
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rEI2nFli2RQ4RsjMpzLJy8
	0ln4O83KalMckTvivDSQM=; b=QeIgNrUP0zmAxcIDUfNi1NUWKioCWnS4FwSSvJ
	s6MByU75pDgNRRVxj5TiFMpg9EFPKzU4hVtwuUkSO7eqdfFlsiUBaY5o7VwAai6j
	gnaz6aXbCpn4aMcWVUHBjqAGoOHPno2vX0Tk9ED+2XYszrUTqiNMiGFrt3o/LBgp
	VD7jt+wlaBGX1ncWVYEDYzmgX3kKasBn7huFaI15D/2gk8z0iLOCgOxrs+qwn/Ej
	QrL5jAyYEbO2LmepT1n+kMSxhScxPNyRzdBTBLJxab5TJvxsaf/PLftKbRk+w6Jl
	QtnajlWAYBwf8qr/uQT+QsJN1d0lp0D4DLksopJP6TsnUz2Q==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1vtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:30 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc3a482af7so469788137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343290; x=1797948090; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
        b=aojQQ1OmeoFGfLnwK0ArgsoDrO3Dq2SzqZPl/gjLPFih1kn4EKSqks8yiEHW0jCkhW
         w7w35gfxTDAY1cB/DvUiOOvMZCnMEc+zwUZ+/3dY+VWhJzXANjUZbJlbEj4A4ABN1Oan
         pFN8HrmJ/4r9lAwhDKe8LqemEjecVsiPC15fmUpzXoRwzHaOP523uiPn5TO/3DOK2VHm
         n1cmd5VbOPTZrmFAOSf8N2+HAbJs0lDhMeNZnzPi1hCyOH8hv5A0aNgUzEaOvfqBrV8u
         jZEX4CMKyosXF2PkA4Sj8i+X3LaV7BZuuB/ie6VNFzUL6DQr9Vcfq4Bp8ggAkCPy+VKh
         hyeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343290; x=1797948090;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
        b=goEuphfaaVRguQqO1yVj/A2dVqgipIA+h55X+P0lDpjPTIg3Yc8gV4IqG/ceI5NJCp
         GiGe9lhYU074kXtOIorNOIw6z4vacBkzUBK3nsgEp3KDDacYg9kDRdj4kmijbZGySCFr
         ZJXSsYST9Lt9EtKGsNbOAzJcpkuaWWKNGk1ZDfzB4+wz4gTKd/2xY8NIR8q6ffLAtLVf
         2hm4fFDwKoE1utiWFDQPorhQlTSOxdu+LTEcsNXRfIr/iqe7r7ewxQBcVTIfmUAXUNo0
         Lg3Rmt+0oYIOos4ywMD67VPi1+YL7d2SLkiCGA+SdP2Y4NKT/UnkQu2r2BDMEDbyiW0K
         8YVA==
X-Forwarded-Encrypted: i=1; AL+hErEb1pyV6tYc2vho8HLDwlRhbvr9rHVs9iRqQs2+TxfHhaaHdUivfZ/ugaVsieEoka1NupeqOoMQH9czdBZV@vger.kernel.org
X-Gm-Message-State: AB4q+uGmaWXpuzaHVGVbiQr7Rw456uVux/ram4cE071TG/TyTEFSQGsF
	lSux27BJ0BT6zGvB5EQNi4q3oEdnl6sm5xRgh8T3b58NtXM/v/aWb5EGBna0n5N0C3l75mtc9xC
	n+rdNPSsg/URUx6B9f0RwMBIt/aISyXHlYCjrozq6EuY3FMMwn3UrXHjbblaXxdVFmced
X-Gm-Gg: AZFdTZeK201ej079GRwdgO+thuW1z6TVu8BjlEUgLnjeo3dq0VQr2DNjZCAQxCMZp5T
	xeGFGDWwT7i6BSvcYujCLWaLThmIWxs1oQ4dv9+selLe2Mfw10P/LjZXkw2AfRW3IGD8JRUVlJO
	eq+k+ZsrSMhJrI07ZBhHQaCSL+Y23voNbCvvVdMHKKqXl7pqspqtv9MrTuvwcq6cAybRbYvidaj
	ysK1XB5yBJ4io2lG+yjW+OqPBsb5ihm8GG2rwcEzK6wcn49DX5cqBGmljIqoVi60PgOT4hsrrDc
	aYwkC0GLtfe9+4rmJN2/dRrqbKlV2W+jKsffGXmRg8/I1JG67qgNgjIV+/OHa7hvM7xvuom/nAg
	lQqKw3eD+WtI+3bJopVpZPGDRIaszJnPIlsbbTbcGg5KwSN30fXzccwF1FWDUHnDgazkjdHAZL+
	k46tTXlNmF5TQWPATfSFOeoC2kLp3s12ZkO2f7s952VOLIADnu4wmSV7hmRigopzyXmlDXDHdX
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr4958936137.27.1797343288260;
        Tue, 15 Dec 2026 06:01:28 -0800 (PST)
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr4958869137.27.1797343287733;
        Tue, 15 Dec 2026 06:01:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/3] media: i2c: ov7251: fixes for Qualcomm RB3
Date: Tue, 15 Dec 2026 16:01:16 +0200
Message-Id: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACxIIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fwycyNTQ920zIrUYt3UJEuLFIsUE4vUJEMloJaColSwBFBHdCy
 EX1yalJWaXAIyQ6m2FgD82MoZcAAAAA==
X-Change-ID: 20261215-ov7251-fixes-eb98d8d48eb1
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1732;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bQiJs4A60SpFSgv1/8D1/NYBwrxPoGpyLkwnL0CmfY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUgy5jRqhoaBIS6Cdwpm/tLJtAgwkjbBSfjh9
 Ju7tjzEM9SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFIMgAKCRCLPIo+Aiko
 1SFHB/48KgVbCF9VjFGXtO1IRzQjmS7GNuAfi9LtocSzy9zft1adJ6RTWiNpPkOfmvXjKFwXHCf
 1tP+EcZcxudR5uAop08yhwjspFU9m4xxeyayiGuTBo8XGPxWKziGFNrKi/fpshapDE3MC9y23pn
 7Gboku7s7UC6/pgzkuPc56nvEItspITgrwope39b4vITj0vBltAz89xPmaShycngwn+Mm4RFHD1
 u65wGv9EukRElEG/Ow5e6gjF3JGWwubAunUZP8544bhUBJQk+Z1gDt5SFvTAvxNx75uRZ8zP5VJ
 aUverazCgDKTJs/lEMWlHA1OOMiH2bfpeLlB26rFWCVfBj17
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXw1OuVLeZCF5n
 H3FGtAV0D2gOBz5Fi5xtzESd5kwcdAE6Rculgd59l5jJynRVQKYXI27JSpG0m9f01D/drqQPBz4
 SMO8TkF6Ad+nmbLO/dfjf2x2MTY+xHA=
X-Proofpoint-GUID: 8lRe6o9tHkOLMPYUo0NisO5qMvG1ZKgB
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21483a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=1KfNZqqYsQUW0r3p3VcA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9/8xIK6jl714
 5jlS/bnKXYAQPxTolTzX8oYveKuO1OamIuhBJ65yrt0mMrgiU9dmzoq/TzXKN2eQzmmJRgVvQV5
 VIxRwbx3X0Lk7K+yKSXIcE6Ie+9XD/utU+2qRxRGb1cN97WUrRZzuJx2o3VvreO3OvMOkW2f6q3
 qo+dzruVL00IViBYtZEYlWOzqC7U41/Nfm05R5eHCjpXm6FgPc9DcjFEiNc+xPteqYDOpvng64Y
 YaUeNZFKiPZnYmroUdde6hbZBS69DJqbAVTNNVv8Qy+H9pE7d7YAJSPhpNVMmkWBh3aLmhlOmes
 dbD74mVzzU+CDXTJfRtHfICPyNYs6hQAympBZpCDnzt3zEf9HSNaSoFXX3kgxdE4mwhl012JXSa
 QfiF5fa+hhwzoob+ECsa7bynfj8ZtBLKAgUZ0G32GpX76avtmL8qzvVxBrM/gkkcgmDvdOv7bQ7
 DEyDnbgdyEnWbIYXsjw==
X-Proofpoint-ORIG-GUID: 8lRe6o9tHkOLMPYUo0NisO5qMvG1ZKgB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

The OV7251 tracking camera on the navigation mezzanine of Qualcomm RB3
doesn't work with the mainline driver. With the 24 MHz clock of the
board the data lane runs faster than the advertised 240 MHz link
frequency, so the CSI-2 receiver gets no frames. Once frames arrive,
libcamera still refuses the sensor, as the driver exposes its analogue
gain as V4L2_CID_GAIN. The last patch describes the camera again.

I could test the PLL change only on RB3. There, clocking the sensor at
19.2 MHz with the existing 19.2 MHz settings also gives frames, which
agrees with the new multiplier for 24 MHz. It would still be good to
hear from anybody with another board that clocks the OV7251 at 24 MHz.
The second patch renames a control, so applications that set
V4L2_CID_GAIN on this sensor have to switch to V4L2_CID_ANALOGUE_GAIN.

On SDM845 only the CSID-lite receives data from CSIPHY3, so the camera
streams through msm_csid2. libcamera links it to msm_csid0 and still
gets no frames; that is a CAMSS or libcamera issue outside of this
series.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (3):
      media: i2c: ov7251: fix the 240 MHz link frequency with a 24 MHz clock
      media: i2c: ov7251: expose the gain as analogue gain
      arm64: dts: qcom: sdm845-db845c-navigation-mezzanine: add the OV7251 camera

 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 40 ++++++++++++++++++++++
 drivers/media/i2c/ov7251.c                         |  6 ++--
 2 files changed, 43 insertions(+), 3 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-ov7251-fixes-eb98d8d48eb1

Best regards,
--  
With best wishes
Dmitry

