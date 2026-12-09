Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827859;
	b=wFdifj7oCW+uZg90Mx1kW8fYgfA0ZA9jvAnmyIcbhjcl3Qy0K0XwB+/daGtkypzLhVCy
	 sBK3CKojGDbuh+/O8JM1tiABEMpyaHhMZMgpbORGYeRRZ0v+glrr7ef+eAWwxdBi3jGwG
	 iL4E7S3dyVsWfzQ80u8inQe3Cz4PzF8vtG66LllcFgts6FZN09k4FIUQRsAAZsy4IcIox
	 nDzTNT4NEp31RPGeuq+vALhxSZo9A1NevB5ly/15MTHlPE2g4gk1XQ4scyy1kKsRK8dsP
	 PxQMl8e52yHOCue8rViSLGi0QGtA1NHFOKpV5XdmOFpphtaMlvAujrqnynGInbb226g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=;
	b=GNBSO5fSh5kmaoE+joZjKEgRxGCN/CDTxy6OvOs8SZjThYyYCT19qVJk44ejsr+igWY9
	 uO10MjVHrConrWf2FicyCNanUPuPrbdN2K3dsvMXKQv0iEdThs91Q5hek2CilAPvMxwDu
	 rLPdnmwb2Rm+X8GqPb+vp3I34Og2XwofhplPZW5g8ip4l6rqJpf5+GsGJ7YbOq9FaSBII
	 zU4QVWiLAH3F6aIG5XemrTX3JDxm34S5fubuzcDW/lNh0g1HnRHF1JQ14nVe6rwGydk1F
	 DpROwLVEOyr3wuCUgNUz/AY8H/aLHGvi/5T5TSp1/dohZrc0pcD8zxBiY/ADEiLrxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7hB3Knn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9gJWx5I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC5D606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7hB3Knn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9gJWx5I
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATKiS2236128
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=; b=h7hB3KnnEKv9RSI7
	VTNYBqXqSI0B7xRpayfkigVpN6y4hOqLl9HxY466o+CYGH9r3LJwi44y5IHc8mmv
	CsqKj7djdfj4vGHXkglAfhZrwNXi3gqdtuhzwbsf7TkAxL4hRLvpOV3n1H9ST4xQ
	tekYghjmQO0/plfmzNbN6hBdNBLaZgqNbXRSY7NnUR4zYKQrkGMM+EfmQkepXEBp
	RnbxfAFXUkyQHL39f5aWTmtuRCxLDei1k+OF81s6cQ0a5EoSj5AoO53bQJA+TvWM
	/3hOl7dxhr3jXyLyzySsl0EdhYCZyz7DQMx2LtG1GzFHY1S0Wg+4Djsjq8IDKRdz
	PD1jrQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjuvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:50:57 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso16064801cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827857; x=1797432657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=;
        b=C9gJWx5IOJrljrn90OjcPiND1xSIcCYJh2J+WX+LYTcftV8cgy7SpfIolTSv7bOaxo
         oYPbyjTaCQDWXI19Kk4Cf625gQJKARlQGIhi7gZ/4Et8yxXPAVarOPiUJJsEp2EaGI6s
         Zh/+ZgPiXp52tbmCX25c2ebx7fhsDOjWwg16RxKRE7uhAVa7IrwhZ8a7JWGtVCX6Pki0
         O8/o9KB4pAPuVMHHN/AiZoQKM8P1woB7J9mLRGLBDeOIgFX4M4Emr4gOJCHuP/s3YnK2
         DPFueGqmbPzvyklGLcmllU5iDpU11WKGJcrz8YOxXthANb2RNdV3Y9ZrIXSVoL1OOur6
         bEPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827857; x=1797432657;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=;
        b=wtrBTp0ysItMTgOJJ5tomYpMLwDdghF+gtEOQewTQ6wXTSUTkJMZfFh4jGFQvI5dSP
         6NNYWMi5oqumAA6MZxoF7W09HqNIlJSWXxDlZx/PFG1MhODPmtg8TgPPXbw4MaixJ5NI
         ZtyjUZuFogNhjPs8h63SOutNgKUEjP76NkPnoVSUrmKEWXInN/L6kj2myVuBylmJZxui
         88YQU9SR9/ISqvL6exRGM9NrZl3B4hbxJfKTEEcGIsZdJlGr3R1GeQJ7J5iUZS66pfKc
         PhfCDqm/g/mDKiAtelxd8wvAzG2PJasE3WxL5PCsRMlT4S2E03iDN06CyOjPpBbtpqoa
         cBjA==
X-Forwarded-Encrypted: i=1; AL+hErEdSSTYXkf5G6GNugrQDA2mExh6tH/da4VSRGk9OvghduNMIyP6m8gK+yPtT9zYy0q3B+zhG7j7MjPRHqSg@vger.kernel.org
X-Gm-Message-State: APuU4Z9wrZCfbP7o6u7fjtnkG2kuwR1QHfby49pKVLHsltBhPagS2pVv
	ZStXbqGAkIP88UHgSvszybhxOTFjctN8AyAUp6bhdoiuvSG1LxVxSR2t2emjTsbdjaNLupUjW5X
	Xoa0cgjMFDW13+91TwPasBvQCPt5ebldGd0gIn8kzzhiVIqVsHBXYY90eLPW8wPcxo4Wq
X-Gm-Gg: AZFdTZfW3lkPE+S+LUIuwOQo/Y+MIcnvAfASeQ1ZNHXMfi5ghfZccYEBbH61rN3aDlE
	rDaGCS5AXKRDgZR7td6ft/K9J9HvKKVpylwfSISqtUE3nPqg7tuhyiCuxsyTc70KnqKs0TC3hwS
	LDVKrIHfl9XFy3NqVI396O7b0Zwvz2+y14vhXZQ547SjZVE4B/Boy1pLKWROMztO+2Iegv56pDY
	+b1qStZ0J/Ewp09FEiI4rmk7MFl6Zj9E/4B32wcP/46yW9HvQvb9XmkbGH8Scxr2VqzKZ6xmRwo
	74Xr2q7pCXtqKE+P9eNuPRBXP3j4EXKhsXw/4I00V9IEjdjDJ8v6xnxl1c1cZ0kRLa5qWHAbE8V
	bVNvIabKFSH5LuPnxu5Njy+GFvtd5QcWyN8/oiWg1yqEsQSZYi2lfhNXLRaD7Tc/iazl2ewq12A
	QI
X-Received: by 2002:a05:622a:5c15:b0:55e:71c7:f79b with SMTP id d75a77b69052e-55e7da81c86mr36257901cf.76.1796827856840;
        Wed, 09 Dec 2026 06:50:56 -0800 (PST)
X-Received: by 2002:a05:622a:5c15:b0:55e:71c7:f79b with SMTP id d75a77b69052e-55e7da81c86mr36257541cf.76.1796827856352;
        Wed, 09 Dec 2026 06:50:56 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm43817695e9.8.2026.12.09.06.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Andrey Derkach <gabin278@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Richard Acayan <mailingradian@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Don't touch reserved pins
Date: Wed,  9 Dec 2026 15:50:53 +0100
Message-ID: <179682784892.70054.14058697728383574462.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205140200.1120850-1-gabin278@gmail.com>
References: <20261205140200.1120850-1-gabin278@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sRual1xCdC0boD6fehJA6itcTe6fAuRT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXwCnef4GS2zz4
 b6QaYIhAo1G9zhcWGs+n7gNAcJ8S+QhBZaoBA0GYsKMPcg44aNByW/IMTsJQnoxmiwAncjVGqv0
 Ym/OmBaT0w2e7kRCyWTMM05iZmxbzJ0=
X-Proofpoint-GUID: sRual1xCdC0boD6fehJA6itcTe6fAuRT
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196ad1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=d1w5gmqd9AmTRQ-GeBkA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2pwdPdtHGebN
 /ooM2+UpqsA+pRNAoc1r9Ep9FnU5eMD8gGvXw2zC49QWjwt4ctJemnyde7Mxuvs85a4epl/b/ru
 DmeKP+wZFS8i2CdFqLhWPPVK20UGatv8NNDfuVOrgapPruyEdg1OebNvjkWWqSR7CeoshLLBR0J
 IiJ3HfKh0pOp9yszUivGrQ94LIQ+S6ImlsIHsVR3nbw7YAoCb7vUR0fHIgUVv8YML87VZjgONW8
 BHmNAkuJOfJAuMNMB6yZya9CeUZWj/nPvYDXCZk7r3kX6XOif9sVZQSsNTyxmaTbwKsqa7x5TCD
 vFrgUgKBs1Q4PxJQnhhRxrdrvgkiatBdcJJ+kGAB1RL1hSXzLGbu9o0pvGDoBmUaGf1x070lQel
 IiMTEuPIQk7kxmkMyJvGpykRIHJTJgp2dTGMzbs47teMiRoN6k/GtycaggEKrSaeYEXnM50T4lD
 mXt9BJMhua3jG/LrX+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056


On Sat, 05 Dec 2026 16:02:00 +0200, Andrey Derkach wrote:
> Since commit a22d2598a563 ("dt-bindings: qcom: lpass-lpi-common: add
> reserved GPIOs property") an LPI pin controller can have
> gpio-reserved-ranges. On SDM670 phones such as the Pixel 3a these are
> the sensor pins, which the firmware protects: reading their registers
> hangs the bus and freezes the SoC. gpiolib leaves reserved lines alone,
> but the LPI driver still reads them from the GPIO debugfs dump and from
> the pinconf-groups debugfs file, and pinmux does not refuse to mux
> them.
> 
> [...]

Applied, thanks!

[1/1] pinctrl: qcom: lpass-lpi: Don't touch reserved pins
      https://git.kernel.org/brgl/c/c871c47ef4a324764275fe36e05b5cc92e73588d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
