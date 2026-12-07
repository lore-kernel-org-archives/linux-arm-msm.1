Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606376;
	b=AdKPJIisfxp7DggOk+doMCLCr1MrzvnFZwbwHkcRV9jqjMKCVfSXAUJIrNf2eduJi9Jn
	 dyTvyY+ijCaF4eVxDJ+cjkR7NQWc6S/IKlotDes7IFYFb+EhUFtAn9LGtqNzn/YXZiYIV
	 bdHMlh1JaGabFFEdSTZQasu1nMOVSz9zNvfMjivtvuji79MSESJLs5eBYNNIIfHkaqO70
	 bft1ShswMLjTKrQyaLKkfoPsBZmQMHX2hi2m3z8QJZqwcWFMPQ4D3R0VEIfPlZinyP41L
	 KaMZg1mTCRrUfMt665zFvcfFDP1wuE4oUPDEjLcrpR9HGQffHvpnAhXyqXghCQLRGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
	b=gPu+lcx6e2U8shspOA1Od7ksR6h6FDyB61C+qkQzMyi+wRpjn0ON88TZAGWXK5t/LbYk
	 8fQ+xJ46XOy1kim3MybkVJJIKKRDBFnQiMDPsVyNjPNzK8Qi/gA3T3BLxOFrLbf78HZOF
	 Vr4wmhU+k0gxaVk492F0KznRWtD3bjREA3Nty+nCaEItrpG3VUZuNBse2q3MedHG9+QkU
	 PLRzXM93wQ9OLDBg8MhNpWvS5UjePF9rDSeWbRSaTyQAmg/hbQ1HL2mjKXDPGpZrc9N8w
	 TBKLvpiGNOKp7ifo87FYyx5OP0U1uppu05MvtWuZqAZIuWXRWaXKxbOwGfaMhz5QB4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BT24bZNN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HhwulgdQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF988606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 01:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF988606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BT24bZNN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HhwulgdQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706bj42880231
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 01:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=; b=BT24bZNNBUIT3oyb
	IHxmOqVQbTHjaIGoJYbwSjPIYTG64UgNvqNviDtVwyZidW+LzTVYHW3CmLyjGS1y
	15d/4KmMK3TbpKeF5wqHqZK805zxesKD8RiLyOiShoSt0go//Bt2Ya8Xk5GeNKIT
	OtsLEUXOGQg9OBIP9Kh+TxSzwFhpzBoXSYBCaw5WvymIqLMQ7AdRJSP5Sv8s7YT5
	dOgewXRYclmuO39DdeMNbsZS/L9p94bKQuG1pzdjOtwdxYy0+bqhOEOvHRfAHKHu
	qa8rBWD027TbOx27Ky5HBGHSGfjxkKvxmm/umuCBtBnqRLzZVI5tkm8+kPeZkuTa
	f97U6g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh4ynm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:19:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so3342076a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 17:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796606374; x=1797211174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
        b=HhwulgdQLsrLP7lJPA093gOaozf+qwwrMuBuyBaJg57uPLTonsPfli95vhOItLTLgu
         0Y33owr+mvEX3tkd5Xxqm31+Uym2VtEQO9ThfV9QdyB4TxfMNq2hbA2O9xEhObZp67K6
         n6vOSVsLzgtkczATsKmDWzP/qNdKNG0fwW/dZ2NzTIVlu61q2nEqntsOrP+v7ix2DJku
         rM55hUxu+TTOlvXCHkq/u637DP1zbVyjQc5tZTg8oPzRBu38RJq7Uk/+13KG7Xkjb3kH
         uZdNnMdBMJVKKrqQYVemR9eHAt+AIpOLoP8dE8W8Vp6jVXgvvDsJTCchycgzoLdGEgp9
         jRjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606374; x=1797211174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
        b=wKqNs2IcFjxysxp+iLMttJUGKL5hPPUKBFWNxmUk5WNLz7RnpT7wVtsCc6z8ymT4Uu
         sNRbWpO1xevDqf/gXD/ImIrwfVN+Vpe6PtaCkOlMPy1xaUQJzARhKNsBBFcFrPz2EuKT
         4VaOLMtalGjWCXEcoajC8OVYrxmj8SjRe4PUIhnFxhK6LG9cxqSW2JLPnyYH3y42yPoz
         HLOafRx7dTN5SaqdBtKaWecwHXBb3is4m4hLalZuUgWSkUBLFbjLZ8B9yXVgUvWk+p/Z
         2oM9fCQEju9bAeP23ugKAaZDiPjWUNjCK6BRuxEYVsjyMi6/z2YQ1l9bJkyFi8P7C1wg
         ihwA==
X-Forwarded-Encrypted: i=1; AL+hErFP7C0kaElqkw3gz0U158uq+SlFAAiQ+cOExiO+gRsJ3L1HTvyKJEVoChlXB3NkgzJ29lE7eZjtWbUcsf+z@vger.kernel.org
X-Gm-Message-State: AB4q+uHYgP3AoTz/VuimR05kTE1vQEYKoUfHwaHvrwU23zoCrEPke/IX
	V6o9/1pblnjp4dJ4N7NFhTfHSF9WbVq5kgxwl4AirKim77/xnRhTPIE/wd47+KoYVYJTdevh4nG
	OWH/RPGlfW95+bGps53TSnyz/kjnxAufwYt7eNdxDCUHAHHnOZ+N9vqQ89AUlT9YCjJSV
X-Gm-Gg: AZFdTZegcWClBZoeW/1SCHvtNZad8NyNIkyEddNZdJVAbzuKequ7AJN0SGgHJ+0qPmB
	HZQ3OP8L4QRHUw3VvKVJvW7pE7tZXMVZnmqX78GnhDPny4W1EjwuAzPEI6RTHZF+QHe2O9F0G6C
	H/UHeTx/Q03DKWZDkFGX4FRgu/WZ/czXM2xCzEOfT6roLLeW/D6vXhhc4bpkFPQTEPUF/o93Vq3
	a8DV1zTRWvN0eyM0ENJEzoRp7eXB1rwIDJieoVhLFkPEnRLJRiZf3hY/eQJkNdj/akkP9hBxJfH
	iYbExmjzUA6nlSQy+TOllwnaXWDLJg7pS7zm0SOJLlrKZTutYmm0uruFMKG6fBiMUkUuP3/fNze
	dDzd4jltwYc+IcEo/o0EhKLc6wlO2Hr884vOusat/qXgXKARfG0ZU2YDkie0yYQUKblzv
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr8341048a91.15.1796606374138;
        Sun, 06 Dec 2026 17:19:34 -0800 (PST)
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr8341022a91.15.1796606373675;
        Sun, 06 Dec 2026 17:19:33 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm5453671a91.0.2026.12.06.17.19.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:19:33 -0800 (PST)
Message-ID: <c2a5a290-7981-4052-9e00-ff2db324ff0e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:19:24 +0800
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
Subject: Re: (subset) [PATCH 0/4] Fix the TraceNoC probe issue on QCOM
 platform
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Rob Herring <robh@kernel.org>, Leo Yan <leo.yan@arm.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
 <179642739288.1649732.4961249508707856828.b4-ty@b4>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <179642739288.1649732.4961249508707856828.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX33JGuq/qJMfs
 InozZXG7KpKgHybHXNV+tDEO3eGhbW9/dbb7H7ZV5wvj/vhFL0n/E2unVEx9lsFuOJoLmj2RryE
 qm8SYk7RzS/khdvECB1ZH+D4vYEKALoqYaeiEP4/yqj6kFXEuyx26w/YwiWp1UmctWWEFHOmDWl
 RwDwmyev1AOuQt+t4zpwMB9NyYkTz83ZNJi9/zsFxohp4Vog05DigpcJay3jGhqEWp6BNAPdxdY
 s3E9kn9cyRU23k8+xM8iXBMCQUKOaSrITPV9HwYZSWbQ2Tp/IUH/8gDpRQDmiU/47/UgKy95w9n
 5H4vRqaUUpSMwc7cRBu5T+ucqM9y5zY1uf4qoaYtZbK4klfHrGPSWaC3JZyiL4G8Ylso1eYIPNC
 e79EHvBql1cOeZODG91Ikxv0qa+GeERVYBTfpkHARkOFKw+tR6Sm4kl9MHZcbh/mVZtwdSlWQlt
 IEq7Ud2aVFmT8IJqpBA==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b1609a6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=eD4vI5nDAl9c2b1NvE0A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Un1VHokaK2MnWxTEQdcw4Qbp5JWQGoZr
X-Proofpoint-GUID: Un1VHokaK2MnWxTEQdcw4Qbp5JWQGoZr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX2RmGgJPW3yoU
 WVwDbT/btsadJBr8n5FNWS2qXmsBDkSB6ct7etkI40blIufxy1/N7kf1j1Tbhns7YjgQG/LuQFz
 JRc1NCwJ+Ms7Av/HUrUc35uGQzRSIV8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001



On 12/5/2026 7:36 AM, Bjorn Andersson wrote:
> 
> On Wed, 18 Nov 2026 15:01:42 +0800, Jie Gan wrote:
>> The traceNoC (Trace Network-On-Chip) node on kaanapali, sm8750 and glymur
>> is described with the "qcom,coresight-tnoc", "arm,primecell" compatible,
>> so the device is created on the AMBA bus. To bind an AMBA device, the bus
>> reads the peripheral and component ID registers (PID/CID) at the top of
>> the device's register block and matches them against the primecell ID.
>> On these platforms the Component ID returned by the hardware is
>> 0x00000000 instead of a valid AMBA Component ID, so the AMBA probe fails
>> and the traceNoC is left stuck in deferred probe indefinitely, leaving
>> its trace path unavailable.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/4] dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid
>        commit: 2709244c36f37b8ef01c592afb2736b6060e93ae

Hi Bjorn,

Gentle reminder.

The rest of patches also need go through QCOM tree.

Thanks,
Jie

> 
> Best regards,

