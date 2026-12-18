Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561135;
	b=icQtUVmw1lxLcC81VvX8COTooIWZCiWJCavkwkDcGeR7bkXonoPT6qmaCewPaVr43W5O
	 Sra+fdx7Xx9wsDUCKh84lb6j9fYUEqao+FkkGb+MhvJPaDTZkolDiAbczxuhDP3ClGakP
	 XRwq15wzittLcLzNOMO3lReYxbY5K5MmTXqHWI5wfs0yLJzKV3ercnXgNc7aoHJ7NIbBj
	 kpSu7D8sR5HZ+daJZuPmzTJ3JDqAxK/QufAh3gfOEikQ0ATAMj//2j0SnbvEppnpb2T/6
	 4Qm3kG0M684AoBkGpojCkPOZMHJ8UeYyJ4QvbbQJ+cRmynRPz4nfqQEUKwk2XTmQJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
	b=gUaqbb2SjFV/52OG2pnVJ1qhk7i28PvW7/UyoC/FVHT3WIlUz1QToqNWnlPx52JqZv7a
	 zNmywLyZ6A4v6UF/+QAEQhaG38x1NjMxhzLnEdDWhK96oOv6g3sk+HfamyqOWf1JycNFY
	 plBwhvLiu+fgIIHHEjGYQTQKB3xgahTre15Fflx6lEAkKW/w3vjALDj0X7slanF6fs59O
	 H+cAUGhnFBEFBz3xan6y1l2IO5wnKSSsnFDsldjuUL3lczYenvU+AEjMSKpqXL4i4if2e
	 Kf2iF4uqL5ed6FBsd9wxBeoIEREjf0LfsocRwv28pIkLJej4g4Hjr/YMD+bdLkUVgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TEZRC6yb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcWU+Ngu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FCE606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TEZRC6yb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcWU+Ngu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNuAQm981897
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=; b=TEZRC6ybfi0pDlZP
	N62s54/mvtLkjMLCIG/k9B7tUAmVDd8qpo3+EGGuPFjXLoOJeeQXfzUUWC/S+T1O
	gk+BPrkp686ym/p9YH8D5RM/Zq5r+MmWPMYfa1d89JQVBkWJX3WZBkLgZIvtQ1PK
	ZhCA08GnUEU2tut6WFKuSAoLgXL5pXyriBPKLOMOvdkJoIhFRJQ9utC1krD5NvE7
	a9+yeGKBYvpUfHzITrbxgVbQ+ouW2fWq2fIjQx4iG6aXn6znaVC2F/2wRAw4nvRE
	7IjZdEpXtNImYWaK7kfdC9LPgXusodlVYJ6PHsvfQuOao07kl1l8aZf1dxkHs1ib
	soNX3w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9dhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:32:13 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso14718935ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797561132; x=1798165932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
        b=UcWU+NguI7PMyfowQo2M0m7yuHe3IufREdWJazPu10eLunxxzIHplG5Cr7cb5xDuiO
         LEo1vKvxkmQx9dV3WqHwxCovXYMv9UHY4hGQ9OiZ06+VRC4i2Uh7dX9NOyVSzPjhUR35
         EvhkTxDXwLSie6q0brMHTFjlUed9YixrKCOXamDTOFTbdBp/y33jbtHVQyzhpV5F9m/e
         P+XBpp21lQmyzfzHbcF02t5sAwil7EHDGDLD7bVJuYhxocZ1h5YikZ5yrkzQ++Hp04HD
         zvFDklvQ3Bl7jJoVJ4flFFX/lbaMXinyqY2S9FF1hyTTT4ZGi4lYbkuN528JIp0ZIhwG
         Z3pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561132; x=1798165932;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
        b=oMPc9y4M55e/SnA/G26+sKLZyGH1BMiAZg9GxWzWJOObckU1leUER+/hAaKdTmzKI5
         dMy8zJB0ZkA8XD2gIEWJdrohyjc7FB5gmA0JP1OQ5iAx8NpxK07amEU8Pk7HkFYrePeh
         nLkY8hAooRnDG0kKoN8JLtTqmtg/ATH9yd3/NMpCbM5kX/3mvbFlup6b28n22xkybUDi
         0+TWbZxDAgQ/fW2l/vfzWEdcSDUqoMnVsYoZlqtPb11gMgr/AVRyDlx/vqMX8vSVswFe
         JEVjknAMmzplzT92HDL2zy2LulSp2O4gVvH3aDJFP+2qgAS29kVsO9NNwSWRC3z/phG3
         I93Q==
X-Forwarded-Encrypted: i=1; AL+hErEbKuJjuxJJy91aIUVwaxrkHhVj/mv8k2keAaSOSnFPcQQWuINevpM1SSLkKLwa4AqWQisAhzPioEdR0nQ0@vger.kernel.org
X-Gm-Message-State: AB4q+uF8KHBuGggTgI2CONOOGAfJK6OjHlgUDq4aR3hBKppMoGFsU3V0
	1BfrBaSviYLKXyn73s7ninO4ZQf818P0XR58jX6v1L1B/8NBnElhcVoAmC/KQxnEYBvVHh9Zxfh
	9gWx4ap6sbb/7ekB1UcF6Wc2IhoLfLC0VRzUqvqjxLmG92cLJs37rQJ9wfNyx1wwi3FIA
X-Gm-Gg: AZFdTZcMAulrpjR3Hm0Wv8uQYGSs70axhi7tokjJEeLSvgcWLKwtHdY0y99B80b/THg
	Wo6RA4aJycYHtX5+oyRm9JEstB4LMfB1KO8QkkW5J8ajH9tMzr3r+C2kjrBtTZR07W3+yjq9KxV
	Q7ZefyKcX93oeg1+n8vxrNRhgp2Ja9RnLyCRtW22YLz1fPq/H0PaZEIMxxV1eG2fxxWBHrrXJRn
	YXwiCjiTxDhX3306b4UBCLza/LNuPNdrWMDXQ39Per6IeCV5dCltOBt5ZLNK+WI0kTmwWSKLY7l
	k+vAyn1rOPAMUVwLiz/+EoTMrBqY5CfB1Qn2waVy3A5GWDJvTX0CC3yj7ZIQQkuucrfxw0FxxR4
	K7zLZjP1HiRoK4c0mfSxVZOl0rOLtHOfTrbCjtWR0W5c67Vyjbv+mxqv8+faZvRsgoxmqVbi0++
	iUMAxm5kDfpowYBhQMG3e+Nd7Qf7ImzK/kO8I=
X-Received: by 2002:a17:903:1a88:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f548eb7f19mr33415705ad.9.1797561132130;
        Thu, 17 Dec 2026 18:32:12 -0800 (PST)
X-Received: by 2002:a17:903:1a88:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f548eb7f19mr33415475ad.9.1797561131665;
        Thu, 17 Dec 2026 18:32:11 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm84028075ad.32.2026.12.17.18.32.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:32:11 -0800 (PST)
Message-ID: <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:32:00 +0800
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
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b249b2d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=7CQSdrXTAAAA:8 a=gC485kLsrfH4r9LKp0sA:9 a=QEXdDO2ut3YA:10
 a=s5zKW874KtQA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX6rb1eP8N/bgN
 zoekRiGX1IeK64x8OgRjYZhyWV4uKOGmRjJyB6ts2jQ3NwjUK69i/xZipIbbu8nxkYDJoJ8YLAn
 kU2dQKjgvW8N5wssgYQ3xIM5GK9dOCo=
X-Proofpoint-GUID: LU2vuTy1t7O4qlaMb_sJFWwQDuhfb2ZN
X-Proofpoint-ORIG-GUID: LU2vuTy1t7O4qlaMb_sJFWwQDuhfb2ZN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX3Jizm4mwzw2z
 Fbot6O9fO95FQmBEQGXQYsRnH8xO9zIH0iC8qo/ZrykdQB+hqz95iiWPmzQZA2EkzBHtVeRhSOu
 cidG/PNnuB1+6Pxo8kG484OQ1tlu43jcJzKAj6c1RJRCDmss68F2lr0cGq0ti6o+e1A0pEa0RKq
 ioUifAf/6RbzZR5CZfB2A+wdYZaQQgnH5+gxl1gGrd1enFgtEjAO6JmJwLz/nO/S6YCseJqQTyc
 VLnpmNtbS5EUuOPK2Y8tNgvK9Uvpzp90Rhkf+sdr6cQ/kk36dXa8jgKcq0mQSxMFEtbjUP2LtoC
 4a2keTlALRbThElTHDHxNPM1n/O+BD3v96K0z0AIIXbOR62vYVbzO4+5Id/BphfOqOuf3o4I4zD
 WIFk9kcs6H+BYoEoCbvP0FRmoGRwgxzuFZSynR5XOT+0kfOLvNPIS6L5pOLC6nyRWE+niWajUIE
 Cb5MoaCoxdUYhP93P4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180009



On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On 15/12/2026 08:03, Yin Li wrote:
>>>> +        msc@0 {
>>>> +            compatible = "arm,mpam-msc";
>>>> +            reg = <0x0 0x2000>;
>>>
>>> So the same address space as parent meaning it is not a separate device.
>>>
>>> No need for child node at all.
>>>
>>
>> Hi Krzysztof,
>>
>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>> window contains only MSC registers.
> 
> How exactly can it be sub-block, if parent has no address space, but
> child does?
> 

Hi Krzysztof, Rob

Sorry for the slow reply. We've been discussing how best to describe
the L2 cache and its MSC in DT.

This series supports both cache and memory-controller MSCs. For Nord,
the MSC is integrated into the L2 cache. Describing it as a child of
the cache makes it clear which cache it controls and distinguishes it
from a standalone memory-controller MSC. Combining the two into a
single node would no longer explicitly show that the MSC is a
sub-block of the L2 cache.

In an earlier revision, we moved the MSC onto the MMIO bus and used an
arm,mpam-device phandle to reference the cache. Rob suggested moving the
L2 cache node to the root, giving it a specific compatible, and keeping
the MSC as its child. That's how we arrived at the current layout.

http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/

On Nord, each L2 cache has a single MSC and no separate MMIO window
of its own, so the parent and child reg properties in v6 do describe
the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
the CMN-700 system-level cache is split into slices, one per HN-F, and
each HN-F has its own independently programmed MPAM registers. This
illustrates the value of the parent-child model: when several MSCs
serve one logical cache, each child can describe its own register
window, while the parent identifies the cache they all serve.

[1] Arm MPAM Hardware Guide, section 3.3.1:
     https://documentation-service.arm.com/static/656fa3bd130be919349bb6bf


Thanks,
Yin

>>
>> I propose keeping the MSC child to reflect that hardware relationship
>> and dropping reg from the cache node. The parent would use ranges only
>> for address translation, and the child would be the only node with a
>> reg property for that window.
> 
>>
> 
> 
> Best regards,
> Krzysztof

-- 
Thx and BRs,
Yin

