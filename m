Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981468;
	b=zIJMZF9NznQktXxdeAjCx+YEnED7Xeu5eZz+gJNa96mcJBceKkPVAZN0SK0GIrWr2T16
	 c/DanEUCntWeICWAgzXSYTjmihIKTgudyKUe1xAp0+0YbBvWgwH9Cgr2txnH+90Tujzjl
	 al2TI5Da4zONFanWQAVxzMJdzKc8XkSsSk+neUBLOx7iy+u7dSA/pH8HUG0ERzO3gxhso
	 WSklW+KYRBrsctU2ONZD0q2EAiS5SIkLq382UhiDrT/Pjeh2Oqv2ln9zcSa6tAWNwGobJ
	 dSEsR+MBIUTgaY2wMvQMAEdHfXKKdmMjzdVVGMyzPDpVeDPoTHQMbLREDrBkNDJ/6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=;
	b=uX7xPFxtGAxOvqSA2DgCETAz7VlyrnaMFmwLz4YYvddySgszEp34th/orTGKKt6g2c/C
	 uYp/xXhhe47LF1+BDicrJbSgyO1mRV/R67Yibcgc0thOwNT895borSWLqfWohyWJMl196
	 f0HdWEvUBan7bA9FMOpe/zsvll2g3Yzf+XoGO86pml0vbq4AVbVZT/fisRznS4CtNtKX7
	 GxAF5bxrtgIge+UhdqwS5D+1NfmZeztDLPR1pKc4x0IQ17AHOL8aMVjDZt5B+Lp32KCla
	 gR8vzydtP0kM9igG+pt4rRcyQTUp7DyPrMCkTlhTFIHgLPCPJ/rPTQ0bzuIsvwg4cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PWpJiapE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwytZZn6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874CF606A691
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874CF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PWpJiapE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwytZZn6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAIV074121
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=; b=PWpJiapEk+CO/qYR
	DE44XTIFb3yNPZRnYwlIrN0+QZEW1lo0YcdhHWlkiQH2p85ZNiiQz2oM6hC/SQp6
	LbrZgcVvjLSq90j9lyS79IHUX3qVwtEx5MwxlNEd2RwjLafT5BAha05eIWAJKVt1
	F+kR4jsB/ngwNcKdBDtJyrGuEoG8YmMO9wOzW0CaRKbFQPTy98Z4uxFj9gzfELPo
	/WnvScveOv2gNJj9KX1DakT4+vP1FtKfhWQW2fz8MmgOHuP+NuDBwBxYWgqWIfxG
	TbJPO5gSRVDCUNlSirVnPC5mnlEg1F1Z+5nGyFEtjOL7SQSRRsXn1s2+h9jiy+64
	w4kYcg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90psf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so1632001cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981466; x=1797586266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=;
        b=AwytZZn6sL68DDqXC6SWVLSZ7LfDddZ1Nvrn3ENmz2w+j5KtJ2viaa2QBTAMj6+/X7
         ItdZTKnnaKzCaJsKZQa/vmgHfIgTaVGHn5npS9kQAY5gPqwslB6c54GhFJWAcU8OVxZd
         1Jz6PjzI6jbOBC2xe3JVOFW1uD8/MYm/Mhj0b6/b217XD6RKRvaAWgAVpskA6wwWz5OR
         E/Y3AEW1YhB7pL5HERCMXe71PdSKDYUYBMSbKcd857HLxCwFQWhK3/N80baWOkkUjh9d
         7WE0Qu6Pd8cJDvB5Ahq+BC2atVoJakR/vJPECsqW8W0SiceHGgp1vxS/trnGrSkZ45q6
         y8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981466; x=1797586266;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=;
        b=A53n0Q3d24kU3C+CwS/xztr20yFW21WvpoHwQQ1qqYHO+pK9rYrGfsXcyob2/KMXSw
         qrE121NEdap0L7iW9Xsh8e/Y+I3Q1M6Q4K9Lakt1dxbFJSVySX6OTcP388OPkoogoyAd
         1fU0T6I7qOmvdgZqP1+uMBIeOomkBONOgOotFYJd103XX3qEV/PFoDRs/WJQ8wyy7kLf
         +KXTbG1MrOBuZZ4avcxsTlf9OBWMxVgfp+9likFJAhQookoWJwBsqYYwvpjPww4Xe407
         sQrtD9iTEu7BQj6L4N2p7xIUCuEm8cS5H5/8y7YpFhkuJy0mLvbWB6CjCy8fRXWF4rLq
         U9hw==
X-Forwarded-Encrypted: i=1; AL+hErFbOQwzCLR0suvZSWBk7TatmdW1kuXIVWjsswmBMlIW4q76gNYG/3NtdiQa51lyJvPwbg8kB/SCr9UOMi+a@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bd8xzVPXlq8lC8Zg/Hg4HatRRMBLxL5sSmVAoX3TPmf0okXOt
	WMLAOJfXWZ752Edb0d1Md1MbebnPDAvYU/3+N4o+4EkaT66uOH667HYLN9GG9S22V+wlcicItdb
	7Q4DY0MTPylbCf02Pymka4NXC3N52qMgQhRkDdnx0vufBa6qfKPh0yb5qICw92Qyjcqjs
X-Gm-Gg: AZFdTZftDQj/dX/oTs2frjxW92ir6TsbCr1UlnRnZIO9W8hlkWbcKsypOEY6k2eca4r
	zMJIQ3b1LDFglsW8OgNRTsCY5wnH+CeAxAIs3Tmfo3Bl5AoIfh+kW8wuF6MWVjcvFtcSguq4wsu
	Nyj7IzNNOWTdLBgG/p2c+myl3YWCyJjhBCCYwMkgValeBdXN7bQfNp1nRTAtAzETDR7bY0tRouX
	VTBTmc/ko0odOtUvdFvwat9btFgvmllQsF2yKKug0mF/7Qny9837cOlBcbgUOipPlUAspV9jsWq
	weayZuHTxo3bO1pAkqI5bdJ3hW7+UknyR//5b8POGKYwy+FHtxIeDVm6pVOrQmHISoJaPq7tprM
	sgd76TTSp2Xd1/GowrjE9xRBfW6QEOHPTtubbiHdUWDyWitqg6bxOeU1TxZ+D6sFUtPPooB0=
X-Received: by 2002:a05:620a:3181:b0:949:7642:6de7 with SMTP id af79cd13be357-94ae6af9b33mr396479185a.2.1796981465810;
        Fri, 11 Dec 2026 01:31:05 -0800 (PST)
X-Received: by 2002:a05:620a:3181:b0:949:7642:6de7 with SMTP id af79cd13be357-94ae6af9b33mr396473085a.2.1796981465155;
        Fri, 11 Dec 2026 01:31:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm526998a12.15.2026.12.11.01.31.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:31:03 -0800 (PST)
Message-ID: <8b612ccc-f4c1-461c-ab3b-ac24c1d68607@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:31:01 +0100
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
Subject: Re: [PATCH v5 1/2] arm64: dts: qcom: talos: Add graph port
 placeholders for USB Type-C muxing
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126121140.1716190-1-akash.kumar@oss.qualcomm.com>
 <20261126121140.1716190-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126121140.1716190-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfXxmLewyLtTNiI
 R+J7Slj2NWQ1QiqnwkBDmLK9HSkdyPIuzGg5M3UV/64ziBzDAMHOhqb7WFzUNnq8GpVmWUDDgyY
 V05ZrwRU7qgk5ED1wwyZKAM+VpEu+U0=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bc2da cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ya76iILtSouzqj-4OtwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: hTrKWjzSqzFbAh0laMkvIJ8wx3DOHMtN
X-Proofpoint-ORIG-GUID: hTrKWjzSqzFbAh0laMkvIJ8wx3DOHMtN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3seUQMn2McZn
 ke5fCKSQ7ST5gy3Ibg6nyks3f9Cq/5w21awDfluv+1bVTUhqrU58BFRBl95x9cI0wqyPL3pmxtT
 wwbkRc9+24KYbf/ktQHSmT/R1y6PnvEvE9vUKbnTeHxNdcXdc9wez5DJhhdD9U6LYf5gS8e8/dR
 GcRthsgo67rrS4Oa4oP4TYFCn/klaF2MNpmFArUGdfc5Gnt3BtnaEQVnhkIi3NUzAvkviLkv2Ey
 e5W9MKuYqmw0fevYcQlLDvnp+XrUZApVhTKFrcwcYYrh3O3TvYoraxj69gtdHbKYW1kBPPFb6aN
 8tvRzuRGyCU2modrMWdbpvrPhvsPAl33CycVA4EBrXNgGdrWe0pkQZpYsJjfNLqAUn9cmuJ1yYe
 sgrtklrN9UsfQ3qSES9s7N5iLKGC2tePezrYOmFYjdzPtVRVGo+I3qQaURdzDCy0dqnmAuCcvOT
 2o59v9KRF/mfBFuKzbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

On 11/26/26 1:11 PM, Akash Kumar wrote:
> Add empty port/endpoint nodes on the primary USB QMP PHY (usb_qmpphy)
> and the usb_1/usb_2 dwc3 controllers, along with orientation-switch on
> the PHY. These placeholders let board files wire up a USB-C PD
> controller's HS/SS endpoints directly via
> &label { remote-endpoint = <...>; }; instead of redeclaring the
> port/ports structure on the shared nodes.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

Please take a look at the connections in glymur-crd.dtsi - the
respective PHY should be wired up to the USB controller

Konrad
