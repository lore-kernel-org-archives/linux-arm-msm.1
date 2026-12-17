Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521405;
	b=xib1dO2IVQOEeffITQnQxYNNQqOJ9d7QcptdP58rsoa5O8XeaMv1VjHAMmuQqp5mooo6
	 vtDm3LIcdQrc+KfTxQoDcCU606KL79F67Af12HRQCSeL+54oGvHFTjU93pBtTHmkefTsr
	 A+eyoVecCbKtk21Gby96agx1Wa8PiCHc8jbIt/b1LDdeYHB3P+/HmTkYa7zhSp9SceyA1
	 EfHZrhq8ZXKVGawzU9HKw960tbIzu84VCnadsxSPi0wAdAXY5NVtf8q0pVS0cLUrOS/Sw
	 uRFsZ4nhxFOD80wd9TwuZArHS2BtBp6XVBsZ/2pdQcW1uwUy4X469saqnkXFQ0pe22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
	b=Z4WKIQk5552EDqkIsvamD2nj/B8TjT78pGkVdI7zTqnFDqYqMydmaeTPp81Z5R3ZMn6d
	 XCP26oUtM5fGH0/hiU2iYxvP8DmM46+0eLQARrYsOlgQRyvS0q8iIf3s+ldF5Na32DSfk
	 hL86YioISfAQt5IBLO7hMMal9bLVQYSaBLSfRTGxOQgjz6xACSj7d6cP3hglN45by0ZyN
	 TNoyYZkT1aBNVI2FHpRieyxy4vaeP2Kxgsv4vj+vvDuQiroixRXcTOgSpXUq2I0B6SLZY
	 Ma60DO8mKRfResMCh8P/yTi88sWOxefhmLcgjmfNvxxAFd10n7afACNyqtgqEQCPJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Py6SPqb/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4O8JGO3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB1E606A681
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB1E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Py6SPqb/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4O8JGO3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFB0rq3795953
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0uFNZkZHC/lRGaco3AH2Sj
	FDrWqKkm2JYEgG3GPPdQ4=; b=Py6SPqb/XGbwygcbaHgMNToNtRPJwA86/Rvujq
	t9SsiDMIyKJLDaZQ7tioncWoI09KXjScaUvveWqpPmvKutY73gnMBkp6JVyOVcDc
	fzKe4X+kJVsAFZ7UuvSiNvL86nBN/e+kRsIeiiqg8PdMYUuXAgLW4WHlmPP/QtK4
	V4AvlwSRYw2o59FE4VjYisD/DI9TiOatl9G4IPGw4hA8DZpVPbsnVLpIGJH6ppqC
	R3ZDdc96JZ4+Ukxvo4cKZ8x7TVPRHrSzGW4BIO/lemW+KK+B2YKz7iJpSNfhaQpM
	mmIDtXKNzYaPw/cJpG/CNx/DrIz7xeWRKCdlbjj8bNv+Bhtg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhwj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so102697985a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521402; x=1798126202; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
        b=D4O8JGO3bCfG6VOSykCbma1uhScPNsZK5pt1GNYGC1PdTaTKYzpqQtyoRqCEC+zGK4
         ILToQ3mR/yZVZ7efuZ5S2yzvwZHt6h70ULhHLAFGmAlaC1vuHhWEMl+5ZJpV/VJINCRe
         DHWpaN2J5Xo785z7jDWjCXCi2s4pGXs2j5IcVOvyaoAIw92Mv4m/RFh+CYyRXPDkQWMq
         xq4Nj0CF1Vj9MGUYQZHGRy+PFvam0ey1/9if0O884hAKQJCyntFE6fbm6m5KRZnPstqU
         OFfXKWSm1Kb2cjdNBJjv1XrPa5l6MOoGQRFWTMMxNd38lVykHxMy57hyrIkJphWRpp+y
         xshw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521402; x=1798126202;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
        b=sHdVCBmIkD77+kxuo2CJ3rfiHotZeoOgL1SAuvUjIru9w4s/xmYyBw8I1x6poAlzbK
         9yx9Je8fRj+kCOSuov2azQRTcA0OLJ2Ymtc8ftbw+hvIQroWmzI1TFs8YGv80VJVmu7u
         lSsydY2mpBfeomgQ1S0PbWDNznbjrAwuBzzrKFJRPjH9W2BtOhX4spC0Xp9w/qhMawQm
         oDilbYnKDYp4UgWvcptTJg+msUlD6lXpdu2J3+z740WZZ3Bi4Mj7YE0MUQPLPi6xupbc
         AnTZbZGhHUx2FEt3ZBhzewS81iANAYOAFlIrfUXzUt8xlYdETnInc6WOIti0gIRKIZyX
         uLNA==
X-Gm-Message-State: AB4q+uFOlxswdZ1Jy7qH+iwm6hzicHudiFa2lxFh/q+qfuKu478Ynwzx
	uMiRwBugXO7EyN0P4RZstnmh3Z4bQb95gJ3lXhjDuqNSf/F8H7mB3RRBYc3Hwo3yLur6u5Msf63
	GF8BeKcdHLrQaeTC8TPFjuIRpiiGx7qOHyFZKg6oKQMsRIrxTg4/TETfdSGWKxnWDuIVXSxJL6S
	65
X-Gm-Gg: AZFdTZdeOsAm3LzWpdyPhoIBv+behhidR2xCsqxvs72nxGlsyniVrwFE44/3qWVzyoq
	zz0TXZKH5IdcZBJXlADT4Uz0fpqo52RzY6VB+AoqoBV7tzgG7m81Mz6pCSI9F/GsN2R/FC89KJd
	E9ApjWEbPb31dBJNn4w1Qo42Wn9baaOiREjxBFgBOJjnj64VFWYIu/b0uyBvPh4wRAqjYuV0OPR
	enJCl8nv/lZz7x8My598BdIi+vYp77XYffmWzAkk9GIWu28tzbyF+Nm7Nq505kn2XMTulRdBloz
	fh7jvxZWPRs0eoilWG6LSzhlmDD1wvbs4h/5104Xiw2eatuiU9HcENVYXCuOe2/Yw95zogknG5M
	WrrO5zSD2vKrfoMnRnhzSOweUzq9bTJC5G1apZbJ/g12+51e1eopXBc2bbi5D36VPdAE6gDEL7h
	st66RtaeBJM/fyHtwfJ0wq6aP4lFFr3Lec1UeNi0MpAI5s1YedtBtJbZJuo36HfVQKeM8y1VNj7
	A==
X-Received: by 2002:a05:620a:948c:b0:94c:993a:82dd with SMTP id af79cd13be357-94f11149d4fmr278943585a.16.1797521402448;
        Thu, 17 Dec 2026 07:30:02 -0800 (PST)
X-Received: by 2002:a05:620a:948c:b0:94c:993a:82dd with SMTP id af79cd13be357-94f11149d4fmr278937385a.16.1797521401829;
        Thu, 17 Dec 2026 07:30:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/2] misc: fastrpc: hold a user reference for exported
 DMA buffers
Date: Thu, 17 Dec 2026 16:29:56 +0100
Message-Id: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPT/I2sC/22MywqDMBBFf0Vm3ZG8TKGr/oe4CDGpgWpsRkOL5
 N+buu7mwrlwzgHkUnAEt+aA5HKgEJcK4tKAnczycBjGyiCY0Fxwhd7QllaLu/HYdUroq1SaSQb
 VWJPz4X3W+qHyFGiL6XPGM/+9/zuZI0cptRLS2lFreY9E7Ws3Txvnua0DQynlC7UHlUCtAAAA
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1092;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=nM31/VTn2YD01j1cVETxIz3udvLigTJp3u6MXTL5aho=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3Yyaz8ewP8xQvG0p97QZ1DBCzj2IR7Wk3o
 dS/VzSi2pSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 wz8ZD/4mTOCR2ii4YVgV7BPqw9aypMNW9OOxVIz+FSj06dDC1DgLZGXehD1+w5pVTUflBsX9Bi/
 B9dY8DyywGrmjsk9mGSDJBTRu3hs9aIUbD03UCYYGV/CjLumOfAECg6EEMWh9ReUD+RRAGPapYV
 byUASAW9dJ0NfWSQ3IJq1RqQJIGQFYZ3oKAGUrKiYZlDqQhgdHvMDGqzi9S8nNo31XSCHLqXGDK
 9/SP1llWgB15Rxee2eQQX4p5e1FPo6cqXClPqg2WR2Q7wIm3caKEGlBII6s1t9fYIrGuVCYSRUM
 6FpqsrpafqZreHC8xj55QgbMt9bW8wil5XHTFpCZJ1AK+la+BCVImoXJDbnTkYafMb2KBvHiXqZ
 AA1CwEZXng6DMUsHfZV8evpHKf9Cu4Ac9Hu+tBrAfJ8I/h7Jz1reGUfC6n8MCLBjvBtMVcsYqx2
 Jo+1Biab5zn5HEkTVBCr72XGzfWmiMNxtCc4nGcv77vaKBzfmGloziW+/+ubkGoy6mqCnKjt0qG
 Ec2WzsA6uRMK02I/7JFdo04lvR4K1+c+5gqZ4xhSo/EZZ7qU6I2WrZKVDx5InDlY5MGSa8lSOya
 tN/DdPdauQQVLM7za1cGhGcqJCJeYEEZMk9CrGh5AFSN8SXWAuvsGtfuNmnrKl6fLdEebJoPoSc
 KA/dAoFR5PjaqMw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23fffb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=I68pd5pf-YxvwJIoRd0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfXygqBNopjyBLa
 lLGXIpU6Y0A17hznpEWYO3uTPZ3wfmSkhP2IQFczkjKjYALM5lKrGimAlR3AW6d1LmV04vnCPBG
 HlKFoLCn2BCEg9+l6bgBPXQwf/gAWRw=
X-Proofpoint-ORIG-GUID: SFl88tcn6Dy9ulAlNVJtKeh6GTXFmAd2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX8ah8zXvPZDBs
 ASdgGHg/oZ+o1T0ADdqyQFPLWgNERbOdHRCxOeumZ0th2u7qQtgr1FfpKkod1v1cXdOt+R18nz9
 tY6sq3ldHq9yAPWNKoQrUQrsCzeQ/y7MwyG/naS83LYqLy38OFtcAuXWoUhdQT0OrgLKc7XqcpS
 zGioDUFoOTgugc3n28WZI5g7kq3x/3QVzRnxVrasS+zWomxVSUuyfjSnZ/Z8GbyTNwem21St6la
 iuGN4CwOeaS1ray6nBrZ+VhrXUdJtXJajJzNLxguI2jmrfyl2OmfDCbuwbBH6t5M8w88i3jcBs6
 AYR5FicSl22qLLRYEZi3OZHMFLkkwfr0zvpLrkE5RSJP2DCK1TF8oZQYa/Dfcfa+np0a62h/3ce
 +NAEBCmvNFawz5e17DgvN53a5Rli4y0WQmBS61yiSlD4o2efdIBl5SZVW31PyCHpwM1Ia0SXi7t
 FuG8Mx6aVhuN0bsjjgA==
X-Proofpoint-GUID: SFl88tcn6Dy9ulAlNVJtKeh6GTXFmAd2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061

Fix two lifetime bugs in fastrpc found during the Qualcomm Seca bringup.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Don't take a reference to the user for every exported buffer, it
  creates a refcount cycle when the user maps its own exported buffer
  (Sashiko)
- Store the raw DMA API handle in struct fastrpc_buf instead and drop
  fastrpc_ipa_to_dma_addr(), which becomes unused
- Add a patch pinning the module for as long as the fastrpc device file
  is open
- Link to v1: https://patch.msgid.link/20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      misc: fastrpc: don't dereference the user from dma-buf callbacks
      misc: fastrpc: pin the module while a device file is open

 drivers/misc/fastrpc.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

