Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226949;
	b=bfCkDwJx+w0uXaJIm/IuxdThnYBoH8giq5rPe881Szkwi1Uo2Wc2RgBTEZjjx5UDjmod
	 4w0LVxA5EdWRf9deDk+DyIBw7nr+IWNtWUbaRHyrDlw+F+t+xiyakaQPGIqdWgGIVUuSh
	 vAIlUKg6g/OmzSP6nCnz6r/Pf+FYvmQWtvENRMqz8SyCkgiP9gTfAh6m2nWHCQD+hlu20
	 v8I6bFJE+GOOL7pSDFpY8bfnlA4wuRcmqCwBHFQcuwtmFSM4s/MYg0JPMwP3/AEWppidz
	 T1SSBj3blNtVhKkw0hCUqx1mdgsAfzOG6tN5lJxohLCHfTIz8ADGmcFRTfVsd0Eo2dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g+ic9CFRoWsWDBTrCwK3gHUc02Y8pVwvofQ37lYrslE=;
	b=H1mP/avk2Zr/dzEFE845ojPQM8r3kROJMh0VP6eGpsV7xiGpNcJUvDil7AJj5RgWSJN5
	 RIuulpg+Jwzp1WhCroQXHoNJyYoQDLQdoH8WWVrAqBYIIr+EbTL9Pf704rxcE+JE/dPYl
	 dliD0Rjk2wh+y8omJSSZLwpsVTxz4N25+MkXmDMrt/rTIRBtFUEojKT27jgeb/VC0n+dV
	 7gHGHcoYAGNXMD2JeszipbdGbp+nsVciRktBMAcDyYfWoagHMxlNiZuJvQzBobXFkOwUk
	 XBv9Ee8yo7haSRODoUu/2zyEuCNOy2tq8vS6zuitVcPXnd3Z6xofg1rC1yf0kC8XpHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZHCgMUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RfkMyf8K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E311606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E311606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZHCgMUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RfkMyf8K
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQFKt3230075
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:55:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g+ic9CFRoWsWDBTrCwK3gH
	Uc02Y8pVwvofQ37lYrslE=; b=fZHCgMUhsy8JJ5YksUd3wxNrfMSYF3a67WpM2N
	vLWf6rflKdidrKoDcbmglYy4OGtZ66Kf4JPZIOPKzJEkxm/DDNOhvVlft4WD4sFo
	1B64322wSzFpfVsPIgHkjgiaDFm8MqeKr8bbhooRvW7RAwEr3zdRD8JvIZbG1pGJ
	d6YcnXxZQ2zqLopfbal/x4Q5l5Zz6MDBnzb8xE0q7Gvem195PJxZSNC3Pvqn4e4f
	VUWK0QrdcDO2Nvs35O48U1xsB2ugD+UFH19SAr+aAjbt5yMsx8sIWS7PnaGxDlz+
	kLULgkmiADgFRd0g+TfzUA9CpPpBAKeHGtrr4uwEMp9mtLNw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3kntj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:55:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so2327766eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226947; x=1796831747; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g+ic9CFRoWsWDBTrCwK3gHUc02Y8pVwvofQ37lYrslE=;
        b=RfkMyf8Kq8cvB6RXl0I7qBLZuM+Mbn7fjrI2WKS0ULaTboaPAT1z+OoWTZszcaAlSs
         iI0PrXRVjkeKRIcIsEAbmPDpNdQmRyqpKXaWVm/gSJLdjVyT9lsBtSNZCKfYdrYMBdkK
         cgxkFDg/ErMAoJBDb/JE2adWC4QQecy0iksB6IZLFKTODjOjtcOOGheIcYqCBkcbA8pR
         25SfMzMdDa0YDAr2ii7ntFYEu+hs0Bjv2VevQMDsNI1uGIKWmOXFABGopvzxvghp2vT0
         1KX2bwNoTOempWOQ8kRUstyqKEcDHFuIWCSZ2flm063ZyB4eDq5/KhqpuHE3mMyKgqLR
         fxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226947; x=1796831747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g+ic9CFRoWsWDBTrCwK3gHUc02Y8pVwvofQ37lYrslE=;
        b=X4Dh5asW5Bu3CSiDb+ktCVYQtZ5ROpOeDdCYsy76eh2niOtpfZJ7Ejql76EAPJl2Pz
         Lv7zM7yAmRw1Uhh6e1UHrlCnaUEONiZy0bvr1gplPTzBG1o7c94pIu/D7QZutbcv8Pq6
         sjWJhf1xBdUu/K1gbRRR0WLUFf9YG0kDwGk7Um4OQsbfYEONkqOnafktcIqc/1bS12M9
         kR63rv0rSUA/4MM3yXsvSQkJEzfxlK8l+Uc0NdF9SzinDSg2VfFXZcxDKK3dM2+ZUsoU
         RNlWiGpymj9DcF4621BGsRnQrqPwIyCObb33GfOkRMSnXLYBuEOKOmC1sCIL1slVQMmE
         GbqA==
X-Forwarded-Encrypted: i=1; AL+hErHATQPW57N85c8vqOl/lUG4yrp9tbv0NI8hoMB8hEoyl6iODla3LCp9ztWpoPrLWv2TuNS24+4u0j3LewY2@vger.kernel.org
X-Gm-Message-State: APuU4Z/U+xNtnyKjb9ej5/BPNBXlHU2M8yPiZaC1UJ2mSXlEAjkovtpM
	cv1HoMqbhKeghJtipS/t+KSKa07Y2xsOHNdqkDOD3Q0t1tdNBsycubtqwrV0DlHyDam0eIEWUj9
	ethEGh1cJHaofh/s6XawgxEPKO88LUj1UYEFTL4EGxbLAskl2ZhTmnxpyQbJpg2uK1Qda
X-Gm-Gg: AZFdTZerqH7ylY3r/GXBBDuWXVF8/dhGLRNYbbkZhZP6n3ZApuU3xMYl6qAq1lg1otZ
	d1ck9RwBIvSyfqH26BJXRZfV7K4H0KpnnRqW7U6x3Rx+bojvG+A4Zw8HsIZvy5k6T2rsib2d7VW
	mjsgzX9Mb95Q2UMxlwcKUitzh/LVP9fNYcznxl/X/AFJ+MaIDOEoDFkDWavgu/nBYg2FovLyS+4
	Jg0dNCRmtoe/OJeWH5LZCBOH+1gWmTEPVLcWjT5gg/qJy2qQ/NWF2Kmwe5+sZWz1EOvXRwEW+VO
	PqnHYLIVXyHNWClrx8JMbdZaY3+uj2wc1XearMY3dvZ/Yr/rZqA37IoHdKj+3S6B+MQVqBSSjCO
	vUo3WzmPsfsg5BcBHpQnXNI7vY4MookDCEMnbaPiOjdS7PU4pTWdDxXHc5qAaK/TCZfuBI8ZYNO
	nz94Po
X-Received: by 2002:a05:7301:182f:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-385cf429e7amr39369723eec.8.1796226946758;
        Wed, 02 Dec 2026 07:55:46 -0800 (PST)
X-Received: by 2002:a05:7301:182f:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-385cf429e7amr39369689eec.8.1796226946234;
        Wed, 02 Dec 2026 07:55:46 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62387792eec.4.2026.12.02.07.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:45 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Reserve hypervisor-owned memory on
 Qualcomm Hawi and Maili
Date: Wed, 02 Dec 2026 21:25:38 +0530
Message-Id: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHo/EGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbZKJbmJyfq5temleZmKGbUVmgW5QKNKQsNUU3NzU3v6hS18AyJdH
 YNNnABKhDCWhQQVFqWmYF2JJopQDHEGcPpdjaWgDY+i0hewAAAA==
X-Change-ID: 20261202-b4-qcom-gunyah-hyp-reserved-memory-09da35c04612
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226940; l=1090;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=tiWXrySeVzEk+4MPAsWhgUDuUPgNtX/WEdxPDINBYyw=;
 b=VPn1n9YtPZeN/0fQ1dLgFzApYDW7+YBCkcmpMDPhE5F5mgF9GL8MnZoAj5wQKWRS3RJNLhoOF
 FF4I2+6yBw0AMri9TYz+d0Z6wlpGS86k0Akpsdyg7o+Blw/CDq2m/fA
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b103f83 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=oHgnK3auYJ4jCIElsvMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 2xKH88iDy3mBAU_WpN63gaVI1D7wlw9f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXwagVZgf7Euq9
 wds+XhaJTtHRgZzIBhyz9g/UyvF3JNJ3PftrSPt6J1zyXLI6k4wLFA8RRH3gQRZ6WM/oCF+psoU
 kZgQZNXKwTiibPEkLWLX2rkixySWf7c=
X-Proofpoint-ORIG-GUID: 2xKH88iDy3mBAU_WpN63gaVI1D7wlw9f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX679c+HGL0FPH
 zOflbNglPEg3mH3fztar+7gJlU2f1lr9hptpK7uhriofvSJNEKNTVIoP6p6+0yu24e+VMAhoSiv
 w38YiMJb4cZaFhDhtsUUegEkLtiYgCrYs4HKJHKS48YP8Qj+45wjgHZwV9yBdyogjBaOTeYgNpv
 90StnPB20wX/1gAYSnxxphVoNcrf7k2dy5qGdG3wY4bN42CCLG2c9fqSU9IpwHb0BfTE1sd/rKO
 YmePa38RC/CGKFLbVzKR+XkGip4Y0RiBvsXmPlLVE87IWVJCxa5nxDJUEuas7TzATRQXkTSahC2
 97vb5aYyreAZy+FRVN8loXA+Tz1qal/grWa1yLz0RkhnWidN/pVzFtnUuxZ/J/jVk/QKAmtleF5
 yn82tWjHW1UuGJR0+G3mOHAk2IOJEyML/U5bsRdMg+QHfKxXrSStJQe5eGwEtTUtWvg+wYPTOZy
 becsad37uxwiJulU8Qw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

Qualcomm Hawi and Maili MTP are susceptible to synchronous external
aborts (ESR=0x96000010) during early boot while
fdt_scan_reserved_mem() is zeroing its reserved memory metadata:

  Internal error: synchronous external abort: 0000000096000010 [#1] SMP
  pc : __pi_memset_generic+0x16c/0x188
  lr : fdt_scan_reserved_mem+0x2ec/0x910

These faults are caused by the kernel inadvertently accessing
hypervisor-owned memory that is not properly marked as reserved.

Add the missing carveouts on both platforms.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: hawi: Reserve hypervisor-owned memory
      arm64: dts: qcom: maili: Reserve hypervisor-owned memory

 arch/arm64/boot/dts/qcom/hawi.dtsi  | 10 ++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi | 10 ++++++++++
 2 files changed, 20 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-b4-qcom-gunyah-hyp-reserved-memory-09da35c04612

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

