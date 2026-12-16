Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424331;
	b=HZJG3oN8LpXZpJZRrhEj+srYP7RpE1/jOeWJV3G+2TyccD2Ob+Znqkgp4IJ5RhV6051a
	 T1A5qcG+WzwCeF3oVZKU1yWxQCS8yUUcdsXq/zH2bzp2G8aZ0fVvYJpsmx3yve2eo4hAz
	 nNLC/BDEVi9fpDxolsE/Cu9tBcSnRmb/aQA8iUGjwhdagqL1eVzt9nT2id+5ieGzHUmp9
	 pKsGFxnoLdmCkEmdYnh6PeIAyBt8aXSMWzFa6Ltpxevp8a/zF/ONXA6hIFz3t7hvxWArh
	 gYslV9QwU5xU1SD8xi6ioxiNs/mUH81axJ/TXlXJIOy8aFUvltL7oFrBz5ZuDEVE5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
	b=gmEZ4AYTJ4YZF9RpbkmNGjoPmqinOC0XfnYxjH7KEdSh5m8o6ClTDCCfsR4+fHKDnikF
	 wCxQXxinZv+FUP+sgERLxHo7GxsY2SnS2CBotGeZNkvGwDu62DwrD92wYqV/w9nfbHMSU
	 BmmHNnP0jld7D5HeC1pte316WxzBCjMi/j66393k7a4lFEZTwiV1HYtlMphLK+vh9Nkl1
	 qL0+4U1jGqMqYzmSwoOucOBIruPRihmFP2zPQ2CWWblTgUEHdKB/4Oyd3cFjWKZl0kUaA
	 rtm3POzw7u/h6jcoZXSZJit5AxaC0tY58SFz4Rj8siQuzH+pbkmEFQY6QvnNBj4ajgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tf/wAVc1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1337606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1337606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tf/wAVc1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMi3089183
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=; b=JE6GYIT8sdYR1Opl
	wpt4Ix7l50CQSykOcFzz7ABTZeqOVH7esw7d+Ji2S2Nt3HUckLef5xcwV4giNSVP
	xTqOAlr+13UYxDRS8VljDWjlATxIi3uz3pIaF8dJVJSDshdFffI9Lgh8+AXTeubE
	b9jzqCT4XLCt3HyQtHwVZaLsyKBqexlu0ufd3ieO8upEiv3/b+e1EdKLfGo8DtH4
	UZo9MeA1gUGGhSIiAWTtafBhiQ9Ve5khxOMV00DLjeeDJFBdDFrfjxIBcsuI0+s4
	ARYHnN7IsUklwNRG0bSfvySdq5sxrhjG6psa/SlmPA71mc8RA1/9CoIzXrNY/O/h
	Ray2Ow==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2mpm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:09 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so323346137.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424329; x=1798029129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=Tf/wAVc1Hp9H+aofda0xssU43ysgtVQLSHgdm9pBtBuFG+jV+8ciGLRJfNxUvnjg+e
         ExtXzZ3w8TBzlxTC1QfxwOmxkEyKCswIxVD7LMVzYYskyuW0uZoyX62wkaISXS71EVyW
         9ezdQuu3iwv0Ce6ImyyvpS9A0wCGeqZ8oQJaX+vA8QLmn5jaONKkGQoPUSR/pvv45yGM
         X2j2YCv5U6XxCYVpAXJTP1/tJEJ48obUm0fYdVwJT1TpxEIehw5GcbDsXZnnGC/KNqnq
         NbNDDJ+fEODUgffs2QQhB60rpVePu8jK7+TnbLEgHnMNu+gRQvTQZJxAKVBncFVXKdUr
         uPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424329; x=1798029129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=WRKI95xNK6DFRq0iKaXfXioOvAcP6vq0WlOVF+aGbhguWbaqYid7UX6HoUzOVniaQo
         c250I8uXIaEwF97wSOoNEPuNPI1gpyGvLSj8EBDFBVoyZcuwV0JoDlSiTyAOM0BbPDDz
         wpTqKhqdnORtJ6fp92aC7fMK7hR3zFS6RDVrkotmitJ6Ly9fTOfYhsXqMWLq7Fv4Pmhs
         SwbgHpAFq5PTd6CRnmFUIrmzuTCTD/RzGO3ZKS1pFuUm21dy1bmGCCcdJ7e2QqzAez9X
         EUkNnng++ywhZTAI5phlfBDTac6Krqznd88Mw6JuJzJvfC0TR3Bj0cTymG8TuEp/q+lz
         1m6w==
X-Gm-Message-State: AB4q+uHSLTFBrdAcsN+3fupy5Ur33BpQ5SuexAdKR+TRGHxBJjSp6F7X
	O6+soS4kIeZwD5ZPX0PHKHwCUy6myIHPVjEPdNPUi2nMgpKMB/gKqQdSwfExXugynYP8yCglChH
	mlr/benO4y1nahF2SEgxP7dizTtTev+ToeAtS+srXG5XurKyJeIK5wVKuHZL3o50oh3Fn
X-Gm-Gg: AZFdTZen0DXTtBYoZYmdUKNyh/pTNfpEgCsiSAiyioi09lov2E2N8hcugsVgMeMBRaa
	rpkbXNfM0/gMyAr5BT2rSHk1E+oEZjFijgs7iGMiib+LMXLQQh0B4vSwquVoJ4fTuzeg3wKhQBO
	zdvJV9zXYnYiVEIVb0+NfewAxcmsMhynV4qq4DXNSOJHtwqR+B4IpvEO52doGCWdP71mfqMMr5i
	txs2ILODbwx9lr4Y5y2CPFcWrJCrdEWMN+lHUkjnepZAmbM/VHB8kevm2Wtpt7rGuhDg8eJlS/5
	8gc1qa4tWOPD7SEKkj0X4BqKrHhlpxv35P8VAldUhoFsO4woGkZ4UDPq2fzI85qxF6KOXGGQUx9
	kXGdilY8ANidHr+oo+kcPN3TF8kJ3bf0XEbHRXLS9pE0Pr2/O0IluiDjCPg8WZKJme0IZV1hpH5
	1uCC6xnxXL66d67ylXyAZtLTBeMOHV7QC8MkNiqG4M
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668531137.33.1797424328885;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668516137.33.1797424328412;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm5215357f8f.41.2026.12.16.04.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:32:07 -0800 (PST)
Message-ID: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:32:06 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2284c9 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=kDpRPQCD_wX7qpL5a7IA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: -SOLdzKWhMSfEJfoWyAk9T89y4PhUTM_
X-Proofpoint-GUID: -SOLdzKWhMSfEJfoWyAk9T89y4PhUTM_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX5rTHNRz3+y0O
 9+cU2zpZFXmoDaKLUPG0e8fRjihdxCUlr6GIRX8yD3DuNWq9HxMfJN7IeV4Oayb7Zy3wphkQZy6
 Ohd5xjL2bnIJDRPvDwzAfj4aRRsj6sc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4jiwN2ASexbD
 6UJbkFQuvlrHsT7iZzjdIQYeRWvwlPO92JvpTIDXs0JA980etIs4Ud4t1/fJsAUCUOQ3Gn93TKB
 xMk4iXiDEdJgaELXmy8ANutszMir8CCH1E/5O2bOdYcBOywrJeuqy4XYPgptExXXWu6XmyBLgrq
 g84kl6rC3KL5gKzT9CV8KZa5XqeuSoo5y8DCX76LmQwuGFWan0lnhPRhhY0WFaXtT/eTXJwCWeD
 QsHLON7NPnruYFr+hwla7CX2WelyhzSf93vwvsXP55ZznobW/NdYPT6K65TWU7o2F2yrx9S1gsq
 OjkxylQlwfTfXkuvLdmG2xjAoowDesQFuhDNwC/F9vqLub2p6fLJIdSrYv/pkPD+z5gb/QypX3S
 aj7uWS2hmRws7fr5TOAzM2SWb8N33URIhfGsWJQhi957lKuDXkDuaMuNKP+PNVUMa7UXci49dX9
 Y6nbxDRkbXBZB4HW3aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049


Hi Krzysztof,

On 12/16/26 08:43, Krzysztof Kozlowski wrote:
> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>> that provides power monitoring and limiting capabilities for various
>> power domains in Qualcomm SoCs.
>>
>> SPEL enforces power consumption limits to prevent thermal overload,
>> maintain system stability, and comply with platform power budgets.
>> It provides:
>> - Hardware-enforced power capping with configurable power limits
>> - Time window controls for power averaging
>> - Energy counter monitoring for each power domain
>> - Automatic throttling when power limits are exceeded
>>
>> The hardware supports multiple power domains including system (SYS), SoC,
>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>> energy monitoring. Configurable power limits are currently supported on the
>> SYS and SoC domains.
>>
>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
> 
> Drop both.
> 
> Please drop the tag, this did not happen.

make ARCH=arm64 -s -j 32 dtbs_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

make dt_binding_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

They are not applicable for the Tested-by ?


 > In the future, please add only> applicable tags. Otherwise share how 
this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
