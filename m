Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615261;
	b=u7XJQLB8tQQBt1cFGsynvJsy7OawK9R9ZSaR+fTp9Pxz4x6QU4hNgDYEaRPWPr58zVNA
	 DNHSF9wLphzyks8jYQcWUtJQistL7Vie5qrsTAGnPfI+2uRyHsnF8ijiVqSgOQnc6bTXE
	 /vfpiRaJf/lZn2A4SLoHNUrNPxUIhzaFsYb67LBCVqWHPX2jcntiilfOXW9o1H9xW5uYV
	 T7FuXbNXxjrWi8VzomHJhhlEoCFcZRXT1Wg+6351sNdyacUQvFEyxoLmkruoyeMSnwC+J
	 vUXptjK5xZ4NWhT9lCf+OH1oF9nnR3BwzVG2CsVQl6d0L0MCcaokA7TzmkovQiBfnWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
	b=NQseXV3PKkQ9mIeLtV4c6RBDH/C6DeUW3g5K9aqaDKk2BXTbqlBDRYEC0JDsdpMsKSWg
	 W1Xfc+6Jpa260QVxFS5amM0f8Vc0mxKmLzjFdKNdeY6Oc5Sl2xttKz/Ybl41ZBPqL2s7j
	 bEtGLGAv/gl98SyM/tClN4NeLOALP7fEcSmuWj+EJFuUlZDtAl6Enbbp99RZ1ajuQ3aLg
	 Su05GwH8ayrNX3U8J2DsEG87wOtu4kt6xX3SVaBl6mJNFi9Vi4H7HmOW1g5bvKpCCImUK
	 BUwB8Fl2M4R+MhgBDcKXzO6+KHhCHHT5YKiqxJD57h9e7B3H+hcePxjqRhxodDzCsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmzzg7x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0EA606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmzzg7x
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwMT3034850
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=; b=NA8bUncr7zFPwR6r
	GqC3X5J1Y4fYgk3Y+POt/NnMYZjiaau7GtSDvZ6Qpa9E+YXVontojvFHDUscDxYf
	nkZRgbMFz98zHsdRxBjY04U7S4XK7yrQqwUQmvbQJ3STmD+gNbsnvBNwM95r1BoA
	+h0fkiI+/wOymLt2hZ2TKGFAxYCI7EdsjaSq7UWZuFtnRe1uWbMgDcauAjyFLK71
	6jp16nXnUimmg1p7a2yh8zAVkqgBsW9teGj/uh4029Kr5d4dtwmEKZnMIigWSRDB
	BRBctJumaPvjmqruSInwYNzq4Wlf7r+5jl7amb/223mj+gkYh2jY7QAFkRi7B6ew
	tw47Xw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2q2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:34:19 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso2733568eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797615258; x=1798220058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=hAmzzg7xugxVldqCIlSpkdVZCObwf6k8y2G6YLEGWFWTXaUsKnkod2FWWBVnV7KE+u
         A9tQXNitAl1Lx1CKIp/De5bj4JLjOkW0FR87vO20stuBx3EJ9QuV9ycPx2whmc0ds4E9
         sVqAqaMicLZb0wo2sp5A9/PR5cEZVE1oC3Vp3Y+57NooEdLSvepZ6otFRbvmzlrjZzq5
         Nxue3Xu11E7/2Bk9M9KrpJ/8/Fob0D4rcn2yk7yvHIoF+T3MjrjHQKVuMA5mPlN0xfXG
         c7N08pg+wqAcG4emE5KblgJmJHh0k1/b0TY4McjM+nQt6p3r1lldcRUfF4ysByoHqji+
         1DvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615258; x=1798220058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=RHFCxyaVGzxh1TmrkWGjsVn1cXzej0TXuCH1A7Fogf5Zl50g5eKN+POPGeqvr6h7GS
         wRZvRTRFBDG7HygyspNdOVpEynzjZywpjS5cpYGHAvpgS7HQmJy5k83p28V96I+J3936
         cY8/f9f4ehRuWEog8J2LQ45jLLxydTKy8m5lcReAiAOqNY0HhPD3IuqB23GkQ6aGFtzi
         tJCVOJXQYzbCoVuEimyslo/cRvdOXiwukNkS4F5aOv+Frf01bzgdo6VAnC2gkLFmszlH
         dbVXVchWHRHBlg6K0X2lMcuew06FpaigiXpa1vFnh+2a2tqvkinp5GM3qEJUcsncurVm
         ssGw==
X-Forwarded-Encrypted: i=1; AL+hErGwnnL4QBJrETFJ8KhhwrD0863BytWRJhIkG8iZcFw7Lb/RYjk8WhAJkqxaIs2pVRyJj/rHns5QhPlLLMa0@vger.kernel.org
X-Gm-Message-State: AB4q+uGEyN5tFSDqDA0KR17FApOSQE+uG/hMjRsoubWcODBZ+5FHGdaK
	ZBFJIE2StoVWSmCIbpjLrAf2xE+17RlA5RDdOcSppv5trbTa/ArSQrxOunrzaLcYmh54OVXnKC3
	+aQuo57/to0V4RrYelOR75G58638ocj4l5Kfdt3IWa0UoeTkFR8XvwbsN0qsOCT+fux9e
X-Gm-Gg: AZFdTZeU3dZZ3qX3GRHjT7o2MzEG8bbdAEZuYaIfnypYmt/NHUbvFsrkH+ZCT6vbFUr
	kyfwPVM9Mrl0h0qKidki9MrzAfhEuerwPmgkyHlg3zgMo3M+xDMNoawgpNAqoiLjU9X8RNCbwu6
	KqWSL5liBikKU57wednmvgIMCT1W2gKeOfpic63IR0JhIV+BYaq8mJKusGPVriJn22TMgAYmKj4
	gENCLvizsLjDq3cNFcMqWat05hjOc/9Ev554WEzwrAXimKCyyhBBFSEN5zMhn39Z3Dm0n3ZqPcy
	3fj0q/9LTqVENdciFwdTXiUN5fK/bWgWpmGeQw0mk3btIb3uqt6P0H6z/8WtYQmNorpG97EkIAN
	NBijq0GdgAeyIl4MrYkkBcWioW+kH7UB9KQ2aDSKGri1GR3NggmCdUHvdrv5p7Wedxj6rt/KCIe
	7D8hdeII2mHs49JMyY5nacWEteadLVpGIZKA==
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924443eec.0.1797615258105;
        Fri, 18 Dec 2026 09:34:18 -0800 (PST)
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924413eec.0.1797615257535;
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm23743897eec.21.2026.12.18.09.34.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Message-ID: <0c8bce73-43fd-4817-b8ee-5238b2865e6e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:15 -0700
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _Z87MZECteggTdh_MHdUjyBwKBNTx1sm
X-Proofpoint-ORIG-GUID: _Z87MZECteggTdh_MHdUjyBwKBNTx1sm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX0AhDqJtEJrjv
 JfG08wVXfYKdY9pLVWNLpAW+Bbg6VM4UgOAWyVRWWCMQCJCO0HLkFgZGOsF8rFUhOztcRpsMLTz
 yoDugBb6ANzdt3ee6/ZsYWR7blg13njitdNeiUDDQvN+ANHe2ba6SfnbWo1RGi4gw4v658BXFpY
 3PwbEi9wwrKgpZz32z8SR3IyEehgkxJtc3adFE/uve4gs+C3Zn0QIqPRH4ay0txqN2iKm+NsBCa
 SVPyA+77fXkCnzKIN6JbKzt1G9upOFu9R8OMh1WZ3ZYH4nYx9x8WN90NwjvNyDSjyc3qY9A6vcI
 Zzq0KTDzPLrs7alm5an62Yu2Uve9cgkjh9GIRdtytYaSSg+PikMx8QbFf+n/SyA5cdBX4qQt/iA
 82Xar0iX9/iP+sgfMdSeTChJOxYNyD4OqyBVk9fBvEr4Vlenv9kseqzXswu+4SZOUszQX3c9MNx
 /pP2Upk/S2uvgTJr6XA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5TKywlN+5rXo
 ft9olDNghT8Tauly62EO+USmMjnCtpacpgJokRdXxfAuIjghshys9Q9TeAdDFtAcTx2K+ysVxPF
 YiCsdt8QISZh53jD6SZUJMscpJLQV44=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b256e9b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BWQC11sj8KLq7Uw3elkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180069

On 12/16/2026 4:47 AM, Xincheng Wang wrote:
> mhi_pci_probe() saves a copy of the PCI configuration for recovery
> and reset. pci_load_saved_state() leaves the copy intact so it can be
> reused. The driver never frees it, even when probe fails after saving
> the state. In one test kmemleak reported:
> 
>    unreferenced object (size 96):
>      backtrace:
>        pci_store_saved_state+0x100/0x220
>        mhi_pci_probe+0xce1/0x1510
> 
> Free mhi_pdev->pci_state in mhi_pci_remove() after unregistering the MHI
> controller and on the mhi_pci_probe() error unwind paths.
> 
> Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
> The fix has not been runtime-tested.
> 
> Fixes: 8ccc3279fcad ("mhi: pci_generic: Add support for reset")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
