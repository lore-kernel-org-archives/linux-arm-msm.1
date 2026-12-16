Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380809;
	b=uvNErDlFU15by7v1Z3+B4qFglIa7tLdXqNBPv4q6jxu65Zd8+wenrssHW+BHMACB7lgZ
	 /rOB3DFphfx2iY+uRG+le+E97mx1KQFwVUnyUQMM43s9aiVO2UrJ9vtvHKzIZ2YlQNjGU
	 vIf0kYke12tnqbbuqJooxYPMoLya+lKasm25E/thLQD64wWRh+JtKQeIhlvOnZ0tyawNB
	 zA9r/GQ+LO2kDTZGUyA6wF2n/oS25Yry/wQiYhtwjS5Gta22H6+AbiQuuA5PYNitNW7O9
	 DjvvyZlhKJ3GvfkLyp/hu4PCenlszuWZopWEkqIHG3z3pCYB+wVWiMLwWYcM+5oZusQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
	b=pi22uicTijXpk9T0fO+0/zdDUERIJ9x47CkpUfWLAXHIt39VxlLPleW+iom4prONGIIb
	 gQQGrkh7m5373/QaXws4ZGwjOF8RrnVd9gV+OZJMv9W+++HHPmrISWC6IhsbAMZshyRVL
	 ET1F9AbzzjDP05aeKLV5Pc70nNKJxoYbdi42QHyfdl5W4G/DxBvW1JOfYRZCy4twcsS0f
	 Pxa0P1uMaHXEAYDXkk8URGvcpEU0DZjyAIw2zs5Cwebs40HRWctAPHjfr44gIfyRvitKZ
	 7yVvx9bu7x7rkoiwpr1eu9wiOzy5yyehBmCI7sd55ePea9koPU1n1spgyn0UrYkZedQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9CdkCJs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FbUFt964;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CCE606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9CdkCJs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FbUFt964
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGr0x2376152
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=; b=d9CdkCJsTNf88kOM
	pOMcb3+teccsfIvDXyzP4pV+HLlW/V/5GR0nVTWDe5f8E0TGjPRD/Q0KxU/GYL6Q
	0rYA7lcOBDJ9QeVQ78mT8GmKsUw4BgaYdATBwFWSQUnV0Kr0kjxtjts7iflfrVBD
	72qKd7UuhdeLpiTF1KxdL8peZbgqCxUc6AxAxxp0/c+DnBuYFakZA91VVNDdmnlP
	b2AnGKFF7VG8kXxrDuJr6tw08e1Se3feM7TYegemXFlZmubvmMsnPoLS+ma+VXPJ
	wFyS58IpXPEc/gLDsAV/0dn23AFvsurs4wUUyXpYNYziaCY0NISPToBCI/apDYD4
	PYKO3g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12yc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f23c7782so26715296d6.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380807; x=1797985607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=FbUFt964BVAoWdvtZZTz2rTbL76cY1pTOt3swwFweLFS/ki5ee+u7MFZyx4zJNhMfh
         /w6MKzN6yn/hksnr+WefALDixvUotcSDkaFhj9cOfJQGUF0G73i/drFJUyXqloqYN7iS
         qDuSyPMoFh3zsis+DHwwdRGYUnPg5guVMWV66VV8GWA7ETAVcN+csvXp/tiMdr2o8f+H
         nM2rm4LZ+M/BUa1BOsJGgodueEYLmOXNq68FITZNsntEsFlUDHcgyTmgVdQKmwyzjQ0V
         AjJs1nPvsDU76rRZJKytr15sHpXY2Talr0AKXAvvjFtRmLIxbAOAuLUJts7rD3cIFkdB
         BHsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380807; x=1797985607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=c1ZRJkOYC6hnAf55DRGwxVNSILq2ZJvYoL97PnjbAyMu2cfn4mJz18qw2SwjSXhM2o
         ac6ZX1fpx4eYws3mwhZgcGbppRBe5fN4T90Fx92Fic87duyCcFSgcB8esRsQMpIOF8vi
         ekd9i99VH8YpyRTAZx7KVL3r57K/MqV3OTxMoNi3Vy1ANS11P3vCuZqbR75Dd4oVd5zF
         7NW31d6eRTMeVehPItDqtA7dLH8h1iA4yUToGm6Mm1MMO60MWW+WqbZDlen1UeHuWU82
         J8BKk5KliwTG/04R2OcnXjIWdROUOJFAzi4HQfFv/eJf8/aQJ52PrCOh1ACYTfdvHsEA
         rfDA==
X-Gm-Message-State: AB4q+uHqPd/qC4hYRfX89OrsWyOvmVtovKkdYkEk/fX7AwkzDfI9JhIb
	x+PSSwykQtMPdMLmwI+Sk1azDFIcOjLRpGb8TXiPJEMwTGibx7qr6TJi2qcE6knDC39C4JpecBT
	cZ6M8tCiWbLOoeTawQevMnUKEUiAclQDcxF6jml7dUmebzjKAbb7fRQa1TXP674Ai2W43
X-Gm-Gg: AZFdTZdNW3zq4VJfYSlBFf3f1EKG17Y7JRtQT4jwEGeAiO9J4zujnwL4nGnKJPSx4uq
	GfGYH7oGX3u00VkbnwyXB5AZ6Xg6FqWl2ju0oR2XAme6vGbiJJXKLTbN8JAmvzJ34vEXe7h/jJJ
	FUXwR14xjE0bt27j8M9QSuzVWb9gLO3ioK+PJKZF4jdb6wjqmt1uFFOdOcy2TrVY/ImGjTcCXb7
	W6yqXUgtLg80BX9O6xMNlHTlRUMf4HbxJHAvNI2acIBLYUq1jfWWRrq9rTL8dHK9daSgakY+ZOC
	Rf44vNvzqx+yKKvi4F47uL9527fTkaaTTSrhe+HXPeM1q9Y7upugYCSaCsxKgxDerUx0C5ZWCv5
	m5qzkdnucKtNNuCKC+UUCGa+Rzq9dtziZwcbbLrNSrbr7lk5oQL4+EGn8GrU1ZdpXVAF5HQzG1M
	hb/QNk0wDxeplk+9FkFF2vcCuS2Iph+i9MVtUAjaFfp4IzMwuLaQ9OEiea4Ve1ZXcO9CMvM7XU
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a9e with SMTP id d75a77b69052e-56042037486mr438291cf.31.1797380807263;
        Tue, 15 Dec 2026 16:26:47 -0800 (PST)
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a9e with SMTP id d75a77b69052e-56042037486mr437951cf.31.1797380806668;
        Tue, 15 Dec 2026 16:26:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:19 +0200
Subject: [PATCH v3 12/18] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
Message-Id: <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lyC/RhXq90tuneKyFvDopgAsaWNG76MGyNpf7nniC5g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqrDqtTamcCMnWp7dyNadffF/KzaOLeVr5jq
 WwBqh721QeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqwAKCRCLPIo+Aiko
 1XsaB/9x8Ihr07A6q/TftJR5W47gmwIn5ab4FQNe2KndbcRUPPDS/NWQ0n87ThHLe4e1tixEjsV
 A624zfaRL6xejNbRqDbCptWNqzpHr91FkN4G1PvGGjuJcJ4JrBKzDLrAQItlOVIQygTfQEPEE/J
 A8M6K6PBpKDMrDEHJPqBBFR+/jSLW+qmhAzh4ISRuGDvvFWR5R+aJ3D4RtnBhv55aNQQn509iAb
 Toec7hiWPyrIB6SNvYseJcHJ4cTfJ6oSqSTkjlszBDpRYi+IrMSEyuMmTxdqU7HqD5ZSvUYD9AH
 dF2xZuAauvZmaYZm8oltmRo/cBBKAc8A5SEIvi+wFUD6rE2e
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: RMkZBzbPziK66qp_fPcGhwXkDzBdUxff
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX+YkV4Aq46XCl
 gS99i3djs3C5doQQ5isDNEz2/GGYfWt68xVT7ynQcmIzzSKkkkxyzpcbea1b00K8fJgZdQQlJ3V
 6cPf+rZ5iHGPCA2uL/ZWJq80EjerDONNE5pfvLdYhAr3X2y29lOmT1SoFgLQzpG1fXqzNJVkjH0
 taf1+VK7CZu0J2pYM+DOco8n7Inhf1dv9o3P8eu168ve0oJHB0l1JDaBhuGOAb8VtXEXhMl9VVl
 ZBuoHVMNDkgDToI+Wne+MxFyX/GktJtEwS4gbnAXkdy6nJaVJ1i6XSOPi9PK7/lqxozacIAOFuC
 MVKK21biv1sQqiZNPs4i/XAtYF+MVzKL4g2SQjYFnJOd44qBE2LyuqNxF2II6HBwYH6TVGvNY/K
 bTddJXvE69ZwDPR7KLv8Oeh2KhSEjFA+PD9fLsOuZC1fNflEchXuFFttwGq6yGmrkbsRzdGntm1
 WzE89tfTnjjahuzL6mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXy0u3sBJmZmzh
 H1SXtvNuvpiUapcPDNcfy3uJFxUz+tYj1DiAwnqU0w/ipHn8oqDykah5UJNFAymjQLRmhFqmvkx
 zh3qpQ1aHXfD3jFO8hjCNVCQfv/AmxQ=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dac8 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aV1aGLs9sWuR2ZrsAnUA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: RMkZBzbPziK66qp_fPcGhwXkDzBdUxff
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3

