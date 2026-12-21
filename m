Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847348;
	b=jvxKrB2WnIFt0XOTViyqxppNklWYKm0H04ClOIdOnCD+mHy4MAY26EBklcKbumwvooPX
	 Tj83UsNw25ppiekRgb2gvRQC3TAYB3PyQgli6N68J1zHymSYMCO0eKQBLNufgVJhdfEaK
	 O0Bx6JMjY62/nACa9EvYUhSCocT0iTdXlwhiIRDZQFCURrel/igi6uUWChDDEYmIrv3Il
	 AN0iOd83vsuy9IleaBtEXn+ldiZfJn1axbjTWeCrmaaMJ/tqQ5zH0HUiVmKaU2nY53GjV
	 BNn8q9Zbiw8B9XVSH0GtYVsn/PCB8ciDMOtn8vBP3nK0ppmTQD1anXqcRKFSL5YyjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
	b=b//7VQfnJu0vALnVkZWfAoSPdn/OP9zheR+ELgBq2Z8sI7+iLyiPhdSy8K1dQjnfFjQQ
	 sIeHwBom6YAwkxLTLbnbKav0Un2GrPi0eNRKiBSfLyrkLDid77OPEMjvMHG0U6S7but2t
	 Cs4YQSHedoRb9uOoyU0aKn1kqc7GE+EiTbmv8CWaxWYGm5x/v36i6K5zvYGYMVdjlU3FZ
	 NJnrr+GIlR9oraalauBFN/1GdacttyxRDjUVeKONP5dJwmSxAzX9URl9tsf0asmZ+2waw
	 kw+ExHfrbQttfg6rr4TmZYH736KLPRBvf26/Qc9G3mp7Zaxa1Ik1embSpC72bX8namA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5FE606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9o5mP805233
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0CNGDPWbCF8
	fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=; b=aZDUVgZnHLi6xdZtyzoROpyxJRh
	aeHeGt6zo0rXWPrYUEbJCtAc6+QhNisxLTmrpS7onfzgyQF1W1gbs/NQs7rsmNY3
	IAqbud/SjjUZI0yDLIwBUyQFqRf3jVOInVoKGvuCpX7tLwBORGXxdu94ECcCzlGD
	iwP5KlpJ4UDf4aNX7N0ghsJtDcKmCX5xpc2F5mclZE3mmpfgvBqIlTx50wq7iFNS
	fcBmuuKPUaGp2kdJgF3/8txrMd4+VPLDsAV13Gij4AlINoPbax9+3r3ujfPKmi/m
	FPdpKpO0ZmCyphJPzA/L6uBcQPoF3aiRW0+jkmNBzKzeHZyYoe77mK55yKg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgpcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa9a4b98fso214215eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847346; x=1798452146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=Dy84vHeHUFrmkqBAPIK3loulcUBaO1e42cg9EO3T8ILRQaLhiR95VXIYL58BXjbnSV
         Vojlx/ax5QmW7Y3C18B5PFt28Iad5cVWYotFLnXjMoNRS33+bvyLTmEzN87woGO65NpD
         nbJYk16BiDk8FJKJZG7oUZPInoB1CToka9jp8Q+cH7bSa8EyHXtq64xDDQTN7DJL/cGN
         UB2y4Xa+8O40M0e4YMQxu3aUtzz8GB8jjZOBF1uUmpyeoB9zJpfuUCnpdNkdHJpKXAKo
         v2xGgeEIbvgWPftyjPywYzLUU0bRV2gAeQzGSAXbUeWTHSeJk01o8juESEbBAVjEBo4V
         SHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847346; x=1798452146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=rzM9uTBUxwfEUgwbRYFV4dmBV1iVqnYo2eoAA7u53gm9bSD6/0l4eSFoC63qSd/fA1
         G8rHpDMAw3TK36tL8RO/F/hSAHapNTKNKUGxVbosLSnGxBygwxcL6CTIasvK9NW4yPfT
         129nYtFHU6tQeOr4t2jSan9JkFX+8b80wngINvnXO5KhdI4LyiEbT/aYa5HZ+Pw5IpQn
         A/J/qze5zWmWfSX/sSN/5EXkdBfPy852dIx/FjAEX+4UKc9jiU2e2bLy03mNT9IIE/g3
         /Xx8XvJJpTn3LFse8Hf5C1KhdSkUknDRzVngsyXmp/yvpjB4iCyQoSYWpXGQOXxflLGV
         gekg==
X-Forwarded-Encrypted: i=1; AL+hErFpmKs15m02GVl2zKUsyhz1c6mJ3vlYOF3N0HL5U9kE3+NyDIZzQtIc/KNtJiuVHfhlPXO5b2oA/cg4RX4L@vger.kernel.org
X-Gm-Message-State: AB4q+uGup/ystUYYQ391c1NfsjwR/YEgF7qU3jx3VaKbGQDpyBUY10PJ
	MLHyvpEyOrSxAq/0y+NihsYLF/3iiVEDeKecjPp7ue86XJrMZG2fZixUkU6jGXXBft5HLSYJHnf
	IGOS0K6Yn3oOtgR/8hBTzfsSsBQ9NFjVCy4ukmj4YECeuOX+skgQ9v6zuydu8AWWAXVkC
X-Gm-Gg: AZFdTZc+/ubvV+BjSn50KPnfw5BzGhalNT6Qfzi2zD6vtfQLIMipq3VuG2ivsFY4V3L
	LHk4WcyXlsJp9VSZ+YRXnKxiSi2Fj98vDYlzuhwOIDcMZk8S8Z8iJOMlkawtZEXVp9eGVC+Dpk/
	7WXD+bHrYTiwV+kSEjgNiCUhvRiPwo1fg3vntHayLQ9SozsrAvDdaRFOmVqKla0vn3PQSwx897D
	5DC4M91P4LprT/XOCNAdaOM11+TCB1M0WI2QNzXjFmPsIuhHdMe6p7VMsDpjNXupjje3MRt4U31
	+SNoDOnFIzt89cgB+p8H+7u9qxJj2J7RLYQQIb165EwCpULcdRuokPAhUyAiesXkeTdg92pBKwj
	ePttmMONokGJQK7gI/5H7XFcLJ9bU1cZp0uKgQDJukC2T8BMAaQZCnIdMnV7vMo6R0smVpfB+zu
	rFVgZVKvw=
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089917c88.2.1797847345949;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089866c88.2.1797847345333;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm22411882c88.13.2026.12.21.02.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:02:24 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        krishna.chundru@oss.qualcomm.com, rahul.samana@oss.qualcomm.com,
        yepuri.siddu@oss.qualcomm.com, vivek.sahu@oss.qualcomm.com,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com
Subject: Re: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
Date: Mon, 21 Dec 2026 15:32:18 +0530
Message-Id: <20261221100218.2834257-1-wei.deng@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
References: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwuzJ20ji1NL5
 cvN7HxUQgMUlnje2dLNMTXpaHnsTTJRkR5hz8cQH4iuaKVqKb3Mrc+nxHCc38NNTdwcQplL9Jy6
 2iP7IGFkBiNTjTjjJ32yjhy5tf/rPCcqexsRYHxFG9Nd2jbmJipxJuzS3zpzEvcJynxMPjZf7WU
 y9Anoyb52MXWzwcMr9SLOjdcjnDExyPHPmc1FoieYotjtYe9fCWaxWrlmYGvh90jxXIc0wh0Uxd
 st5JupwymLTUs2RC70we7E4juyV7PCBcsizzNflnsrv85CMI5BxKzCJypyZ+BW/MZ88GXLjOtOK
 SikKMrfqvM0usySQne6R5jkm88akE3eDtzoQIu0eE6XJUaSX9fCiJ1Vlf8vluskmx1e1bmLiq/S
 kNNSuezCVw+Itb964byjICRzafPUXoEcOB7bZC4u+1HlBJBT0BaVRw0xojcaRN8+s6zAP8enurS
 NMGjePk72/Qt8Q9uVAg==
X-Proofpoint-GUID: 9eGrk1ybqE2dvA1lDNCxkyTcgMAgjOAl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4//b5Rm+ypMl
 xGTLYE3NoZMOPvoRqGs9XenxJasDjU6iraVK8i8KH2DZNyzi3uWpWzEmqjsyQZo71RyQip94MkU
 i+BzXdriUfI9yRYZRnOYSRfX9NB0O80=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28f932 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9S7KtYqORQ4VMwPDD0IA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 9eGrk1ybqE2dvA1lDNCxkyTcgMAgjOAl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

Hi Bartosz,

On Wed, Dec 09, 2026 at 05:31:02PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 02, 2026 at 11:44:02AM +0530, Wei Deng wrote:
> > The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
> > UART. Like the other M.2 modules handled by the power sequencing driver, it
> > is not described in firmware and is discovered at runtime over PCIe.
> > 
> > This series adds QCC2072 on top of Manivannan's rework that instantiates
> > the M.2 Bluetooth interface as an auxiliary device, instead of creating a
> > devicetree node at runtime [1]. Since no devicetree node is involved any
> > more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
> > plain auxiliary device name as the PCI ID driver data, and patch 3 matches
> > it in the hci_qca auxiliary driver.
> > 
> 
> Sashiko failed to apply this. Does the series have any dependencies?
> 
> Bart

Yes, it depends on Manivannan's auxiliary bus rework, which is not
merged yet. Patch 2 modifies the PCI ID table in pwrseq-pcie-m2.c and
patch 3 modifies the auxiliary ID table in hci_qca.c, both of which are
introduced by that series, so the series does not apply on top of
bluetooth-next/master by itself.

Also, the cover letter references v2 of Manivannan's series, which has
since been superseded by v3:

https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com

I will rebase on top of v3 and resend, and make the dependency explicit
in the cover letter this time.

-- 
Best Regards,
Wei Deng
