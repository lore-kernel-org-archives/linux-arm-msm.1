Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318238;
	b=4KbhLKZmo3V70Oekl2l5JbUOC5WE+6wahWenAQO+ESxFMLvvC9pksEqtML8FzsJ65lG/
	 7ROehKkG2Kgyj/TbsrHv/LRTDiEJyjoHWI+TXApXmZOeAwRjlJnzzyEFmes2te9rbx7IN
	 93Qw0rJNcoXletgaPBsJveZPOPrjjqTE0dPcNumKgME0tcUndlxSUMqfDJ8sgWYaCD0Sd
	 UcZuAuKuC44LqDJs5QWPvLhUEpRpFa/Vj+okysB/IeDe4oEbB6a9pPGqhkaZZyQC35Dhh
	 nXx3hgveeWJ7jXvpqjR+mbMoDGjkF39MiWt3YL7K6mH0GprtU5SiMi74r5cE/ZuBKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
	b=l+2+BqPJYJU4Emwiatr1TBJRx6UiIGmdd+YoF7pkCsZWRFOUQN97E2hVAmF3jvWYGKj5
	 7L7A1UH/APYG9ZAihoCg3fL46QxY2CVjlskCZvjv/hMjQhU37hLiA06jKmQ/8YJw8RVeE
	 fQqOHC5oXZ6VWyKSYhcLxDMEpdNs4tldNl3ZdHNNOQ/hNx2PgUeeUVoewH1Zd8qxY4Bnh
	 77O4w6xAbHvJoLsz3sEtqdsLOfZ/qyt9gc3z3Vp6NNkKYttRgg7dSlhxg1I0PlBrHW5/f
	 7v3/SYFBHq0Ck7wu/lJc0tnVxFixgNPnjtweyakPZXIP/TZzl64pIY5cWaad25g+iwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDzvWdLF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B00E606A680
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B00E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDzvWdLF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GEmP2170369
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=; b=GTFzyq0V9/Q7sG7D
	cfKnifBexY8Nti5Jt4kj33j/CLhyND4vfe8CDfUyZrOGe00hRInRuxZ0ZdDnppNU
	NPbBAams46v1AR7G39IL0zQMHYnS6mPG64mCqRSByPY9bWeh+eLZcqYrlFCn1QY9
	p3b2W6PotdlVBD5RBwyuLE16xMVwweZsSRQ/FlipYteCUkMEBBTHGXO5/dAhk8er
	7eEEIfmH31/nMFYrvf1qd+Gr67TGGAgWAtNKlgfHFQbYR8hRQBN6rr7ieKmoq8Hr
	hmoJlTiYEJ6J+0JSXqwXsaH5qOGjiMOXE3qEmVOev6KL2LFw9FsTOAOOBerCuWQw
	bHKjwQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja8wuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso462557a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318236; x=1797923036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=jDzvWdLFXsbxlD5lTt4nETXxiJlRegEqCyQdouSeCIrCUkMAWTKjfFgwO/dn3KbfBR
         bHjiPgR9MJL6CjtA4VeO3rz3RHwlf9w7DYjbgC/q/mNZucKAdq1raeqryqSz1Ac1k6KN
         1gzvVBYSHq4Nw0d23XpBGTAwWms5BcguoKxPFJoz9lc+NL2JeRQBpTETkqAdOXiSMdE1
         bbOGx9KJK0vfbAdSsqTF5QmB4CruKmk1cUlBAXks93ZKl7FW9r2ep8zv6+6yAatFo0Pr
         6f/Jpb+6yEhYA/12mbAnpXzQobImdEALAeiXsNeMuao19jdmHAP1x1ViGNImBrDpOSw/
         4OuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318236; x=1797923036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=prkT+dfTeIl2X2QotJ6WQwYSV0Nsh3wD/nLsEsECWCCemsattfpxv40Z46byjXtS31
         K2gFbEC321guBr555R1O6joXGKj5rQdqRkhTq3T9c87hTZfPRdPQWD0UPbrJNGh6BRPq
         3I8s7ZKOYgAyZmlpfnctM0bcb7KS5ouPtxKyatrpq1MQg6p3tFwmT07z8JlOK91U1FPs
         KUyvudlAXQD4Z2c3ie7NOIT2daFXQMNqDJBfj+lr35k7fdrNcc0M6topF2nhaVBnAvco
         ohKKotFHaWrVCIiOcn2u1y1IolJy64nAAdf0xvEDM/y7vdJpl74g7PJfwdcw0Fk5Gjvf
         PjTg==
X-Forwarded-Encrypted: i=1; AL+hErFYhD9j8wBxkC2DxVzm9bJF01sjOP+QvLeT5RzhKBKKKTp3iWTQc4/Zra4z2oQYFTqUPTr0J2sUbat42Nv5@vger.kernel.org
X-Gm-Message-State: AB4q+uFMN0jDGbDjbQgRviPp813WOt6UClgP5o1LsHBHm/PxdAQ4hl0U
	2f9CKWqwZVEJll3Pfh21uLDyn9Js8Iy7P3kvgxmIk0QdZixX3g3g6Cma2HsAhAqw4N8BTj2JY+j
	16aEUBP6m94y8BXW4Uo/+v+d8foOauORc5gUtLZ3erY4adBXPdVpZk21jSEFD8umWyxHH+f5uIK
	QmmYg=
X-Gm-Gg: AZFdTZfD14qlwKZ6pOb2zKwXjXxdu2d/WyGU4ksYUs7wQLvgkOCZiKzMYwsOvgj6DoE
	jwM6GGkFP1NIDhpgHK8vebSwa3BPogM50R1HDpMaEq5VfUuFE92ta3OYSc0X2ZSr7ew8zbW4JA0
	ppgU0iA+oW8jdnJ7Iz22a0BY7j6dsQxysUdhvfyv2WD5zYfY2xazSweLq0/7nJYOfMQsytCUQlE
	d4FGED1/iTaw6/S7XRc7SCLzYi8L6iAxSo69bYSMKxV3dPX+MLDIBOX7hugJjUlhsj5fzP9t+Qd
	eUB+NzMCD8MFPowj18Z0GXRdIFxdBbeq6ljFSzi9LLnnKqpEFpoO4F0Ug/gDcBrPTlsbngZ67Qt
	tRorv4T8MQisuAxyCHLQ480orj8E7lYNf65ht09UpM7maikOhsBwMuDQGmMj4xT38j2v+6+iMyB
	9dgUA6RIXOI9ShNMf37HrvL6FbZ+RoNuIe+cl4Op24p67Cig==
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815800a91.2.1797318236471;
        Mon, 14 Dec 2026 23:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815764a91.2.1797318235962;
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1924194a91.17.2026.12.14.23.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Message-ID: <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:03:33 +0800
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfXxddc1dD4xZU8
 W3MgW3GF/SCCXVGPWqvqiS7ChpD1WhOFVbycO6vrtDJS+rc1Y5zBnDB90RHb7JsVEycXRABg4So
 P6GkKruQcvkGTzfSW4lZb1/wWs6O/Pw=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20e65d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KhlFIAADrHikXfkOj7sA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: vk3z6gV7a2rg7rKU-FPNwKo2fHJar9Y1
X-Proofpoint-GUID: vk3z6gV7a2rg7rKU-FPNwKo2fHJar9Y1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX2Cmx1Mup0w7h
 etDDo7/v3ygATjeBrDSv+9Mo5TZbX4X8LwMlRI400uxu+o1Dy0U5WAS57mL/JcsRsMUKilFhG9f
 7nw+HQkGGp9Ycy3/BiQsTLQUJDF/cAAKTexdNQsPt0JIqAcYuSm6DLv8nECJEicOmEjUjGFv3u+
 nh2+FF3rh+J88JTDCWDTo3VJEVWNiauXwuEHuDz483SF1Po8iXGbS7z97LCRyeqjvolSqie1QOO
 ODT14N/CR1XHkN1ShmeZCo030Cv9szQHrbnZKTnM0O6+pfIJCBRLF0gH2A1qxYdHT01SRyehgxH
 Z4EG+XKlsaGSofIxpa7ajqJhe2054GVKecBymwc3Ch94NOLRKKotgALCjiYe3nnVDhTNqoDVIYn
 KWOqxTxFaxjExeWXCIPIRmmSG2B4HSqTiQEV5q1Qr5TgSZSym5E3KeEJvngSyoGxFirWr8gtBEE
 hkoCxcV9VfOUkhTVg1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150027



On 12/15/2026 12:52 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
>> +  msc@0:
>> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - ranges
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +  - cache-level
>> +  - cache-unified
>> +  - msc@0
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    cache@19870000 {
>> +        compatible = "qcom,nord-l2-cache", "cache";
>> +        reg = <0x19870000 0x2000>;
>> +        ranges = <0x0 0x19870000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        cache-level = <2>;
>> +        cache-unified;
>> +        cache-size = <0xc00000>;
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
> 
> So the same address space as parent meaning it is not a separate device.
> 
> No need for child node at all.
> 

Hi Krzysztof,

On Nord, the MSC is a hardware sub-block of the L2 cache, and that
window contains only MSC registers.

I propose keeping the MSC child to reflect that hardware relationship
and dropping reg from the cache node. The parent would use ranges only
for address translation, and the child would be the only node with a
reg property for that window.

Thanks,
Yin


> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

