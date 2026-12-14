Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263026;
	b=42Fvu2ekws3WbGCTODn5yOd3P+++87YIDa0LDWnZX7l/B54/4uOAbUltHpQdT0Y3tHLx
	 k7mf60EA8LCzu1OAU/IulIMJh39UhSEjHhlRA+w5kPsZEp3haTJmS/J0uiZNR+eLrTbO2
	 85GxaamHQOFMrPKyE+kqaAKZthYiaTU3o8uqhjzI7nr+TWb1Ejfuffiu4Gq4+rJ8vJOFe
	 o7Tsx+7roA+WB0b6YizzqAp4vWYvydw0EQT7HOIlyHIxL+g11/zbb1ZHOSW46VrGUmsbf
	 0mUyLlboQSgJJ7wvSj4iwjFd/BGkrNaWTF8ydoatC/eG9dn16U1oHb9vDlIjRASVLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
	b=w2YZT47XwGR6WcOTd1oX/+1Dl9ffxg4M87QTpRTOMGM2s8cLi0+1V4GlZcNFIOWeYsBB
	 7c8axhgNk9ble6uPUede2/roDDje1bvAgoLuWzaqk1wBXHcyDFpiv+4X1Bu7Js4hOT4ga
	 0ZsJ+ghttd4u9m4/0+3VxLKYDsetbfS0OFlEnUFvelHqQzHMkZQbs+TAV55jE2bd8jJNz
	 SEFKyoJkdSmpVKuPH4r1CzVgpY7JnZuwxMB7kuIMWc1s1cPZgtv0sDHJmryAIryQbgUnE
	 mNa/rNXpBGmD9XvOhl36E33kUcP/T5bcuO/5GM5AbKxriibA95iubiphcm15XIHY4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVWKWncP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtCKnXXT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FF9606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FF9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVWKWncP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtCKnXXT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrqP3671837
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=A+/3UqgjR2SBTe5WWFmoIJ
	p0acWVV7/O/RypnFDhA+o=; b=gVWKWncPMeq30pqbr5et6RpH0kvkumAjz/R8n/
	twgnM2GWwOktsqdl9b5a8An+XFoOtkTsQgVc1A5a1PeOx8wc/W+m9QuGAWgjX2r/
	uD/0YfUdtuwyUsCF0MlnYY8zHOukNzORPD3ac6lLHBuhFUruEm1B9vWutoju3A7y
	QRapn+DbCgkVK22kAmQ6GovVsiUtcYC1ZFZdWa01L+TXTpkxpx13WqYVSdSx8Di2
	O1y+as016WfQ/sXgjCuslRybVicsSUqVSMa0BKgJqdriqmC0kT1e5TbksuA5Y2wE
	BkridtlmWxWBIAn7EQrUCc6dCKLfDoUUj2tR9M1kRVmo/e3A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks3vs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:44 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso306155137.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263024; x=1797867824; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
        b=UtCKnXXTaBawcY1ehYDPXOs4BTwaxNQ9E47robMmoi/hpem+2lXLcHNDwVM/107CWl
         jTFT6npE3j/veWUdX0NMg+PvWwRlXhorFgEntDO/xw2oroUd6R7iwWFTyVAc4k4ZNTXR
         sZ5xYSqOT4kDT8D8IibKrWE+VzPRXfRa9SqbkJU0rtYtIZTBGA3lYkI3101BijjbWfS4
         X3mnZVziaV47dzYICMi/zB83YW+L4mCdrr75m5dfLQbfW8CE0qCoWUpo1WuFwr3hy5y9
         z9UhbKQcegSXat3j21zYyGZSk+CspVoDZ4wBEUMK8URRIEbwI3SJM9XNBPRsMv4LZ1+/
         2XrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263024; x=1797867824;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
        b=U09Y7LWSkXafjb4xReeblNGyx672Pc0M8hPghYYD02bB70lhU7CzUKcV3wecapBkXz
         LAW25VFUr87eRTNTkaZd9qibg8DbmhPRdwbY6nql/Nd9X62GQYx0SZnoZqF2MPJQCJTM
         CCo9kTiLPEk9OfEavjQKL8sru1RomrkwBEDFTH/E90Ba+5JvGjSfBrpjzq0/DBSoUV09
         KnXTCeKZLSJT+OU9RYBjSugHxtmPKQFsCuKDQw4MrEey90PTeUoMbChT2iYI020qiMoy
         etPafkAUZcmbdNA3EpvYwJrAsgbqAQ1T5XI1A43DFJu3apcrX0gwk6chMK4w+yL8nLxn
         C38w==
X-Forwarded-Encrypted: i=1; AL+hErHsEYSWXtYIUM7odmjvLRApHVGkph638zUaTubIdqlXyN/P7xtAWAJgtEwY5lgXQJMZ1GH33DeYhaqKF4vE@vger.kernel.org
X-Gm-Message-State: AB4q+uEd8zo2EdJnGOjul1RAcjFuD/5imYVo5rMJEORy7T+J6MIOFTtA
	rHMvuYNWYGO5JCJywnDYgj70exryAvv7lHMGGgtuQvhuhwlNJmTkJSBCD95CKwVmuEikyYFdsH2
	99Gk6EcJH7BAeGtlfgp54RAdH2ZVCVb9e8GGdBwYEmP2tASSbtRrrC2st+oZ9hpCLcMDQ
X-Gm-Gg: AZFdTZcrM1K+ex1AUNdD2mXkEmlF3FQJCccLwOnExf9Xok9wXWqmyreVd84I/5Sqn0H
	P79VcDbViD1YgkeGI6Q+WnttyAjpJSqw2I9LWcogEQ3RidR45UdlnLTR64RBuckLjy9x47jcDHh
	LbcfyeNP8tntQnEfR560OjkIcM9IrcXOGBDYY8YFNYziMhwTJl105l/dhs53dlBP5owk4iJUYSp
	aXMnt95bxY2VRdCP7geST+/gPRXeD2f0KFh6vsMrAykkWMBV3XmjOcvYFRM0KdEr/RNCgfR1700
	dj4SpTOAH9hePtCkCbQf9WC8qy/Y7+MsS/KNaLjkt3ZUdlym7lIjDFAAQN7ltrEpPt0uBG9Ypz0
	UAjUVkdbKpvnrVNiCkAM/PnfhPZWE0sO84Ze4+zCNy8PCluIGXwR1d8FFUXOcdHZRmZjNZqVbLD
	wZCuLp3OhjVRWuMJgRLvEdBwqxewVlEW1hf0o+ll96IdLX2Xq8vd6w5C2N7mmirDm9ZGp79s/A8
	g==
X-Received: by 2002:a05:6102:61cf:20b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7db94a59c0fmr1474431137.17.1797263024239;
        Mon, 14 Dec 2026 07:43:44 -0800 (PST)
X-Received: by 2002:a05:6102:61cf:20b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7db94a59c0fmr1474418137.17.1797263023708;
        Mon, 14 Dec 2026 07:43:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] dt-bindings: usb: document the Seca DWC3 and the
 Type-C PD controllers
Date: Mon, 14 Dec 2026 16:43:38 +0100
Message-Id: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKoOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETd0uIk3SRTw6QkkxSLFCPDZCWg8oKi1LTMCrBR0bG1tQA
 rU0PEWgAAAA==
X-Change-ID: 20261214-seca-usb-b51bb4d8d21c
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=938;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eGW2t5RtDnhK2J/Aot1xEVO+nSZrB1Vit32drwBdpKQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tjOTac8m6wlgzvdTyCiduwfjOtOK/TkhHp
 jswDPPJBJWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 w6ELD/9Xr0OVY3ahErKVsrqYPCDS0arIC45qWXrCkeENl4crWM6lAqBi+S/S6LgGUpecx/mBjrh
 3pK6mo4yUZnkBEpC+0RGKM4n1CAadVEogMeslEBIzDQGQxAG5q8bHBs8re//nD3e23x3mwAJj2C
 XXrx/NznwoxwQl6l94ejBCauWSgv1VOLEOgj5LwtClNUPnFECvlXXSk4Ky1J8pJj5vaclX1eAxV
 GIwOLcfOU43DcJ7Cvi5pykkYzZ1Coi4LL84E4h+skj4NIc7f3jbmEnEkShRgp/7TjV/cJhI+CAC
 bfPf/rNpPLk2tZEsIqcO2PVR92YBXr2Ub0sukY3LAG42M0dia1dCiL7Z8fd/mXZSZEARfSahlCs
 KA/a05Oo5+biYxBVa8HHOTmbcThSQYhhQoSAVxX/Dmt8YEZv01t9eVOgRvIoibGu8OeayxF3DRD
 Ip7oYDS2csnRtDvq1u/nsNK/zMRs7uF1ikXoBYCiSlHch5dVVrMt+LbEqdvJn3mfENs0xDjHmHm
 W9k4cfYN/axQisqkYXDTt/KdsqM6Sw0acds1myqHZMznxfi9iQJf4xr+45L/N0RxSE5zvrBIrLw
 eCYPcMpSQb05WUjLMJdx0V9pbG7CyPOSCK+mPKKDzfDR3d0D467EJVtjTaFZw1WmJNDeFhMPqgR
 2LSHmy5Rni4BiCA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXwsOER8nRdt4P
 ZDdFSPfoJDhqrzVibZTDkiZ1LftIkgCxbLzHOxPMYrcgtzDA8jbu0jfmMrIwoLktgdHbZdRlnrp
 ipj6fkk5RXUBVojoHdVBVdY/6wst5WhZ5+H1ohU5rqX0BIcy3ntll1Ulx/eiYFr8cmhEO8FgWn5
 Ygv+yPZns50ciVKMsdnSZm2rbdJ63LWoHxkP/I2fRlNuMznu68b4U5x3Ffk2OVxiYjsiKF9MdWI
 2y8YCSSaUkhcuV9QqRdwLf/iUmuVT6iwKmdJoJDNUZxB0NFF650IDgf6/+y/eLamUdHkcoaa6Zo
 yahbTTRcvvdiUfk+GlUi9412znrbqGNYa8p00SPVLJbFLs9dvzBtHh5IofhVlUILgq34t8qXTTm
 AgVJ17Y570ttzu7oMSfOSliZzVv01gTZB+5tqHe3N1SUiITHSJrHzPz60Ud2r1lD8K5/CBUXNiF
 3Hl2pxsxQungO9HCg5w==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200eb0 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: uCMO2_y6bP4Tq1YxuRVsaE4jai9aeM4a
X-Proofpoint-ORIG-GUID: uCMO2_y6bP4Tq1YxuRVsaE4jai9aeM4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX0wOld2/qMrJb
 nb5ktcExqm5MjhpiRqZCF8cq5EpFNkJHaLSVgLRRy1QYvsai+Ga2fLtoRvJ75aLCHZlhuIFnh64
 +TzFcKOCv4xbfA/HYymS6IS5TNs79EE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

This documents the DWC3 controller on Qualcomm Seca platforms as well as
the Cypress CYPD6239 dual-port Type-C controller that the Seca reference
platform - Seca Ride SX - uses.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: usb: cypress,cypd4226: document the cypd6239
      dt-bindings: usb: qcom,snps-dwc3: document the Seca DWC3 controller

 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml   |  3 +++
 2 files changed, 10 insertions(+), 5 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-usb-b51bb4d8d21c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

