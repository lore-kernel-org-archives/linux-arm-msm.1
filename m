Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360712;
	b=C+yHhRgHfUP2gn/Hywop0Ru6w6YfENlDUulvKe4uqGy5IHUDOIQ45jxOoY4NhpHD4dWo
	 4dAjRk4rfcXv3Doe4KxTsU9Iv6OnFe0j4mAL0T0pXz+2WFGrvdiCJdB6lMBluBeG/50b9
	 OnBN8MxNTZ1Cfs9HcJEdS1DPeLhZ95Cr2ClFieVFeRF2wcQ8wbNHBJNuW1+690zxUtBVe
	 81d6D0B+3JvDVxoOq3v1UbhjBcZMSx6+5KcnI9FWTInjE2zQIeALNUSQ4CA3Zaj1RRmvL
	 ETHIxijxGLxgU22pyIDFihySU/KXkgGnbuxm7LtKcXs78eILKfFpeUJPvYfPeRqkPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
	b=xki9CIGd3wEGVXftqaapNK0bsTgnO/t2nP2rGDivf7gTom7Lhg1lp9b4gFJAIct0fDN9
	 pxvHFASIEU9LzpNLM8fhV1xV4gN9lt0+fMeorOnakUw3IxfRVN/J5cydozg806hFMRICx
	 jDVEHcRStFxYS7AwUCz10E6YZcKOOkNE1p18MeqbFpsH8BsF5B59n83nExL/Mfj19BNZd
	 p/j32yIZYrLSC3A+b46CKi9h9/IWsTds8FbTM7aQpR9wl3iE4/ryDhYVSDNoZjeaXWi8V
	 qIkYbxpA5rMh7ae8uBNk4JOpC2hpQhAuMIEtMupW81+8rQchkgsjL3NVQHRJNkkGkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E60F606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E60F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwWwo4032072
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=; b=b3vCsuJEmI2+aajC
	ljVNjAC2GWM5vs0wC0urx6UTdyIjbkpuhzMxRTk8tMpHGB24uh0Ec1pJdLwgbLkA
	Cr7ARo3WqoMYR56DG5Pp1B91X9CsS+pinojgdF3AG4BrM3iylbuKucJHh3IczZUj
	jjdDB5ghx0cBzPYAYjqsvXP5G0D31UiNgslgek9sVnVGerIiSuPEg0jWI4RQ27Ru
	OEnc8GqWOucBDFPjHiW/MEBRJDr7rLHGfMIcj5OCT0ShNnth2HWjrQxlv1LgBvR9
	QucIr3KscbkNY8drQU5LqS24BLKd7rWj7mJCc2vpJhvMDtHMG5LEdBdZqyefUYqa
	N9SghQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjac0bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:50 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso13332606d6.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360710; x=1797965510; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=EprRfkk3uC41Fn4HPS+ZBzvvrW9LzV+JaKJE8RPJIjMRCQBTloxe9NPHBeaPYIKcox
         X01/SWtn7FiR3MK8N2h59YK89jGukrrFaRdnljze/DmV/Dc3b6mvaQNbBX3l5KsKXF+z
         DhCRz/3Sdy6pMb4e8IRKx91LMXkq1rghvrhN5q0odekJmq9N1wDNsiUezuzAgo1cN51c
         EN2zlMw2A+4JEp5ulFBYoboOrDtEB/Qa4ziFAM407euWH410NmOmGhAoWWLwoXfRDKCv
         iQv1Cmyhvk/K4m6yMWoMrINkaykA5yPLzHjUtx62edIonrTsN96vbvpCUfNDBYRKflzE
         QvEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360710; x=1797965510;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=v790b/Zrh/rzVFJZjjW/F69y0a8vUJUSQ1gYeNhOdWe6Z6jFrXS8HKSqq/XQD+9xoG
         Jajt0xWlI/U5sEV4MC05r/Ma7klb3vpnUuX+4iXrXZRcUgKj16yyaAVGHkLB7+VPkB4e
         QPsglrZoLNMRf6G39TXpOrS0MF1n0EzycNkHjCD3qP4UBFpWHrk6TrWTRLAQpischpr7
         FWaFk/KmnVylnhFcmx5TjJBVGJKrX4AnOsMKVsvPM/mrhA8e6PmgG9kID/MIBAWFaM+k
         yvl7JkjQCYb9gibn4gOZHLGOiepAxzdHqFup+Hk2xSVVTRNw+UBTGanXDklCh5DRSrR2
         /88w==
X-Forwarded-Encrypted: i=1; AL+hErEymvOJ7AzaCYS2DmJMaXA773MPAce2yIFgpOOsQfG2PEm+QnkLMxaTpXCReLqMSjz1nXR0ZjJu1IEb6QSS@vger.kernel.org
X-Gm-Message-State: AB4q+uFMlvbZ6s6w/4vA8wAn9dgB+POYy13u+VpnYTo7kKiuHx//539c
	4OsCAmJnEiFr+i7HOV1Tm1UY0Pi89HmBJeFcGZZ8m1EYXZL53EEUHYPj4mJM/PJijifh/E+Hj9I
	T0jGvmqfEbp+/ByrL/yCcn5qC+RfcqOM2wK/L2eMx9KsNIgAdywF5B03EUpd/qt98OPGa
X-Gm-Gg: AZFdTZcegNGfc95ZoRGhI1Y+xO7UjBMlCF5+UpM8OniLH0grUMiTdG93D2MPjvOuGKv
	obrcIPDhMObrlbx1+7Xz55XX7hJUyM4AWnwhDMFKfVJucEefeLknRiPq3ZXcWx28oYv3oXPl9Xz
	iZ0TUmdct/OGsYJCIcqp6v0z9NzVY26bmJisuQ20ybZFzfkVJHxkGhXY5NJ2Zts5vHF0PN9C2jd
	jqUUQ1Jj4K1dQXzcdz5JHVxxZfdcmokJYJ6t81nq8paFiO3Lfu7gm258JcLdRouvCjlhlFJ//cV
	qkLOscfOgsg9eXFM24eKIZNdFA8ztoDQMf+loraxDZIYdZg2Sutj+KDLOJH9WrdnAzqFC5sJNyn
	VdRqXGlSPa3EGSBAQWLdk66KdZwxYNxgeAUicUMrKdkHeNNyNlVrTxXLicPj63IF5KggPm6y0Fa
	RpX7WYvdRJ++JzOcVIz32vpryh6TI3BOuO5cXIvy3vksrgs0z/VGNitsVBGVC0PhBKyeeRR2aB
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5797221cf.61.1797360709967;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5796621cf.61.1797360709449;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:39 +0200
Subject: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T3Q4UzrBWATEwGqI/fNhi7I7WbtxK2ZrYcEfdqEhk6M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8KdsVewaJncqGXSx/ZPegOhPH9uGCFEmOF
 +Kz6B/QI1KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1T2aB/43sB0U/KcSkV5VtvrhNjX+KO71WpzTFWUayI8FVgWJwhPNwl8TDLT/WV/697FMP+yXgbm
 kqYiVbje8PqfIoY5gPkNFKrnJe7Pbt8HEnaUAg0OkYt9sQ7pjZgVnTRhzTyAoYDNSTr8QRZA/8M
 0wa1NGcsLYE+3KjjSCUz6nkAQFQ1SOaluJc1W3joqLeyMdOYYfcUFYuOdMKPA1+kw6W7QSXqpN1
 7L3DNS4eo953nTQGj2P9OL1ddTQqyLzZdxDyEqcz1uP6PaM8IOFJ0sPCRodVZ1kEuw849jasydz
 y45227Epzch8TbJ340ta1J5q8WyV5MQlIC7a75DeM2NH1AFq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX9o1/zDV80Cln
 U32QMyCX1ve6X7TjWNx2MukR0jQzugqNxR/BXJ+QCEwujfJi7+yjcxxJUlqsKg+Nur/juumIk/A
 +KVFXivTRTqJTWxltr++tg+rOFpNwQY=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218c46 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: s7zBkYp9lhpcmvrRd5-19kdZ5fKag8DN
X-Proofpoint-GUID: s7zBkYp9lhpcmvrRd5-19kdZ5fKag8DN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX1bQzID3Dwlwz
 Xz/AV7BjRwocVA9oWsk+w+x28cY3VroOopPtcGA/49FdqYyt8TEO6LyJFfPQZGsFNHjXrUOv3tI
 A3N8e61q7ytIRmUJn4QPZOKQ+Ne9BhUXI52ILGxrZ8TR38u4U1Xz7qDra2y18HD81wBZjgF6Max
 dy/CoLcDk+RNTQBojliuJoTry5/k1aAGazzC1nmdXYJq7Ms6zDifNFsx+p3nrnKqaJ1Xz0WhBBF
 NzwW5mfMTWnHLV2+juhRO7Rb3VMDowNdn6AEOtGgv/7iGOIoDmRgporpChqYc95rObP66Dh/Fjd
 w9RBypzHd+hwybALIt27q+i0LkBuVnnY06ESagBWqut0KrDuGnMCWHG1bMmbZ7ZeXVRN5oEIcq2
 trShhqxv7KzQqZaGI8cCpYZfPMwBuaOySYkZKWdhI23Khyge2GtK7mjOi6Y9+CTgndLYCEPitLg
 L5d/ZKcpYhTnKBcr8Tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

