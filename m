Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414527;
	b=f5X5phSR7sqqtV2Gjg2Lus+lwS0Fzi0c05TOMeR6T8ucAaYTYQOP8YaIm8YSnULQeEXX
	 wZpqJPd32d7Ipz2pUtz8psqpKQ7veyNmvi5zhyxU+Bao8IjDUPHXxtb7Ay/BTNFxBCDHR
	 CKRpiWulvALZ3X33UAygrd40M458m2ErQ6HtzRRMhE3oxZ8BnRwFHtb8Ap3sBAa+GwZKd
	 NcCg8f1AoUP0spaODA1+Y/OB5I/PFn0Ok+iguLOu8KFkSij2AQB/tpJqLB4idpZjxFXyy
	 u2Pza489BkbRTetLevUhenK8xKjqeUwzFJ4Wr/uMZ6kCuVNOpdGD/2370F11LfDw+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
	b=pVrAxpgi9c4peF1oU+8aOoX1LSXwQ4bcPphzlV+2DqbUep3ZSIsYfTCWPAb0GxNVj3zE
	 EAlbIWbSGbZGYH3z4h1joKOqdZgJG/AiJnxPddmDGYAkHOjtohaiiGUKPUX3ieJqnY4Uk
	 B0MTDvYuHtMVSZp9bzZZeeeLSljLoCGCBnR/ZJVyWUCZJB66U70/5yQQetVZdza6pAwfd
	 ttj/DoJn45zPtO/hzA4sxHMuxJtB2Ntb9y+qJQWgFZwYzaN6s6hFRkU05nCS0kWhAo4Rm
	 B5ZEHbXgVSjDLbofLRaEIscFITOs3PptJBAfe8ShASjjd5C/TRE4pzsvnZ+J5jjvSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fGLG0N/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy8q4Cqv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C11A606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C11A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fGLG0N/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy8q4Cqv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BItW1559537
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=; b=fGLG0N/71hA+zVcH
	I8mzo0T0DAiOV6LFLE0Q64LDlH/wuBeqgYxBu5LPtXkbD2BtDdh7j0EYQFb5Z2Yq
	ywCeP1vRa/GcsGgrYgmCvOq2pzNzvHxUDHDLb/RWd/ra7Oin3vO6k8UNuDpOjaL/
	plBFjR1tUu1gxAWXQSTkr4PX92QsZJ3c42k4/FsngnaU6YZRMjW6x3tn4PbIugcT
	wv20EBEFKbJ0oSSNX7yDidoKAQmsKk74fWbD7s3R8z+C/5gQ1+G/syXTwvQno/3k
	QXQsgVvfeVukIOYzsicSTJ2jlnTroFRlaEwIM5BgljmhRsypgm40x6DsrKu2Q0tT
	ePNMQg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhr58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:48:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7401e7a7so35559885a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414525; x=1798019325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
        b=jy8q4CqvEkclRQpslOfvhQ8tG8/xZwtbsWczQGCXaCSSbY1MlAaf4q4W/bdMxwJFAg
         TO4f6Hd+rkF7ph7zpGV6HSAAzjxkJhGDBuhcOWQ32dMd6E1EegLun4LeiFDQ7PmkXkJg
         zKUhU3UaVKiEiuVM/rlwH0VCHmTF+jBW1ixC8VROmw2lnDdsU0wOgYfAMmbM26pGrLGB
         /+/9jt5HGiQ4U2war+aJglYli2uelDldAbnMYxPnHJN+HrmMoW1eio0nm5Ja2zIoYu9O
         iGn+ZtYfgAqHMtvrlPCuLtXMKIhuSKWQUXfEdsZmz/pCROc0qgx7TzxoWZeSK714UK+J
         8Nng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414525; x=1798019325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
        b=flxhNaU1p34NpsB0Wwcz+RQmwHJ39ZJqcdp4TUZwuMDQeqqkh/Ejgfy9TKM4uFOh7H
         7rt37cnav+YoxRJd+YpkeLUFQiwa3VwdfgbMoLCxkdlMXO/w7CFW1y9o9Q+o45RO4nln
         N4vaWpS8rOXsG6rZ3DNSTCcjBsi+f8rF067aT4DvvWVWDHApeuSbZNwGi3twIN9Lr4fs
         vFuety78tJEwvUtBk0v2arX92X8TN6kjWjk7mkIyAfqIhCiL4EQ7cYLJGf5fgQ2FjuZt
         426oRdNb4kzxIkJ6WGnkFZ9sUR9FWQFa/w/N2nossOq98GIcJfJMsx1g1R5KWBxQCJ0I
         l8bw==
X-Gm-Message-State: AB4q+uHWvvGeU+aLvhzJNwJ2r7lWHt7L7ssap9mAzzKsDCCCa/MKlk+Z
	/Kg1SIVCg8VvnhrnMpWQ7FhF78ZEd8zcccOF6B5ACEFoYnrsDH05B9xrSeEzK7aOGadNAl5kqjJ
	XCIhoxH5ZhNqYooTPTDssbd+8NR6sul2kJPHFObWrh7L8DSvaSssmqWDy3YGu9pNdcxnQ
X-Gm-Gg: AZFdTZe/75oMTUTHGo7ZQnGUyux0zVnO6x2eMzugIw1Tqz4Cq4lP1Ks6x9Zas7CEowZ
	hIuND3H1l52yvLYNYOHM9AgvWu2yE6IBlLjwp7tqtfgcY5JGnjUxEpPnGz2+ayeaEicage74zC2
	pJPw5Ldb0co4FQADgOfzsgZiCuqZxArBNEeBbQxFpuPGXamDKhGRdBcnSoUVTgqtcTcS5OqmweW
	A6yaAnkUS13DXfG/emyEFnvG1tDHxNkYV1X+Ahr6FMddewaGXVUi7By0yqHQF0IFQNLWdFB0v7L
	vS9gadjYBdqwJSBmrjCxSdqKzhTonx/t0Qv4WJM3oAm3ea7V1Iw3m6Gg3IK3Blak3YpQt1ZcwA9
	0a2pJbyutmkwpK8g2UiMkyEiUPDF0/4HbppaKc6LcqKhmn5KaebWW9ja29t4zMyPiV1fRWdNkl0
	9uLvIvOQ==
X-Received: by 2002:a05:620a:a913:b0:94b:65:7b8 with SMTP id af79cd13be357-94d461e3db1mr348974185a.3.1797414525361;
        Wed, 16 Dec 2026 01:48:45 -0800 (PST)
X-Received: by 2002:a05:620a:a913:b0:94b:65:7b8 with SMTP id af79cd13be357-94d461e3db1mr348971985a.3.1797414524882;
        Wed, 16 Dec 2026 01:48:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064da863sm1561331a12.35.2026.12.16.01.48.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:48:43 -0800 (PST)
Message-ID: <fe9d8726-d971-4992-a898-fe74ccf6e8b7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:48:40 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4gXXvMm1pdYH9bgC4Zx9m43leSVqUAyX
X-Proofpoint-ORIG-GUID: 4gXXvMm1pdYH9bgC4Zx9m43leSVqUAyX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX7Hd8a4uqfIww
 8rlE9cSzc0ZzTw1Uoj/UVtDxCiq9ktMqSZaaXqluxuOEsC5HCpsewI8z+fT57QuAXmBkuxBOQHo
 JKe3dS7Tf99QcYN0hMhX84W6K+qV9qc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX1v5EyCTGX7ip
 Bja5790MARnNd8ZDaP4kDfyZQETlvoCrFsgeWzT+Jsg4LV+UBjFuHpxOPjOZBSs5A6y2waLl2J7
 6WG5D+CyPsqW+r3lChycZan62wQzuKGXFFvlMeRKtedkHAB+wVDO8X1BLnml2nR3FXm34HFIwVP
 ShDqGRPgjAuwsBFStFOPvH/qbsULVLmrgXYlXtf8marJXUCFyjf2Y0u5dGYtDlnhBEG8BvqNF8n
 Yt8AKu0tqEcuqM63dgnpcb1l5O/LyE+xltNJCalyxTmomaNJQqcqRPUS4EC0wqQuv8JnLX1xyx2
 nnLL5cwnJkTPvCA+iiACmuVjzxk8e5KQx04e1eo1uTjNrrs5mCWKH0x/BlWSRCWs+JG0v9R9QeA
 Sdg6LqI+gjuYwI8QFusAkhu1uf0EiClTpAEg3jaBbdpFk5Ua4lfCCjcvkLhc3yO9MH3R3YSnj9z
 DDt54ApX5965ji2/vfw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b225e7e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=hbQiCVRgPOKiFwCmmSYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
> the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
> but the controller is disabled and nothing describes the devices, so
> their reset lines float and their supplies are unmanaged.
> 
> Enable the DWC3 controller in host mode together with both of its
> PHYs, powered from the PM8941 L6 and L24 rails, and describe the
> onboard chain as device nodes under the controller: the TUSB8040A hub
> pair (with the EEPROM-programmed 0451:8041/0451:8043 IDs this board
> reports), the AX88179 on the DN2 port and the PL2775 on the DN0 port,
> each with its PM8941 reset GPIO, all powered from the always-on 3.3V
> carrier board rail, modeled as a fixed regulator. Both devices are
> SuperSpeed ones, so they are placed under the SuperSpeed half of the
> hub, where they enumerate. The remaining DN1 and DN3 ports go to the
> two Type-A receptacles of the USB3.0/RJ45 combo connector, describe
> them, so that the USB core does not treat them as unused.
> 
> The SuperSpeed PHY is required even for the hub's USB 2.0 half to
> respond: with the SS PHY left uninitialized the hub connects but never
> answers enumeration at any speed.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has good suggestions

https://sashiko.dev/#/message/20261216-msm8974-usb3-v3-18-22f424155c58%40oss.qualcomm.com

Konrad
