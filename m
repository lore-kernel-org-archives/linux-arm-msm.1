Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861424;
	b=o/Ut0EZwr7oWfQUymrdjpMvOzgyhJyZ3NBLKNnUxLl0kuH8bgz0Qoqk//cco59eTvc+3
	 aCo9ongFT3lLzClhGb2QTMlFJBDPeSLRk/hzPXF9QDAnlRp+eCqHfqcN+qkqzbPql6zQV
	 GHMa8yqwQ7Z64kR6b6Vo96Pyv9exGT4K8HuV47JrpUbBHBeR3/4CzgfH6pODs7O01tDJS
	 TsT7/QZQR/mIfREjLEzcfdhOie3kHrc4qCHrhpehGgTIJZCeuEt15DfQcE1o/MbTbRGJc
	 5jeVlgGxitc1frAN+loX7xb3nH2Zp+kBVvsXJt6PA+v7XZ0QiWKSMOuS0eoqE4bBTmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=;
	b=zW1zKKOJINGXhvgBef6XGPidGXx80w74FL5O3uXLky5BcqYzw/gYSOzf5n+Sv2G4ur0c
	 d0QEsM7ePPT5BD4ri4g5vSMmhoArPODxd4dG6QXSeZRvhQ4jfVnpPkIRxek9Gk37RYZ7Y
	 X7YxiS7oWQ4oXtVqfUxjwmDhs3KaTdu8gsRbV6iqQvuShfXrv2E6yhx9tvu7isoQwrCm9
	 /B7owDWZhBdVmsDevE3/2vg7MyrAVfNzZix2KTqTwY8gSGWq1ytyePNnUlcmcYYjaHQYV
	 r7SWcX8DivDTm0uqNuWaN3l7tHD5FyNIfrnFHEkpBUlUPPIxkOxE9f+n6EnDkILHesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkonwams;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KjaAgqfb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF75606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF75606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkonwams;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KjaAgqfb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAgl2925771
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=; b=pkonwamsZkw8wfPj
	1WeOr2G6pDGDnx9KjuEp2wASmzPI6VZ0RPwlM/lj8nqt4gyOs5/STia8l4khbWEu
	anC/A9FX/xbQCgP14QOEvfUjI0u1E6xWl5h3ubl+Nr9kk/XGVUPUPV579WcxQ/8p
	NBAItOikFUuoryOtOC7hDwdI2rWUqBziuuZfV61bj5pnm4ZYsdwallKD0VOEZ/7I
	vG0z4PBcj7mEtmYUONXyjVjYWAZQhyGz5WV+Yqaq6r1GlUQMBwIL3h+PiRQUJJyS
	P9IWELFRPr5Kza0paSv8U4+s3PR/hNYvVJ+2kWXIxfikWGGGBqjRtoShF7n2Uv9k
	SHLcdg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsdq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1ce9158e5so57899e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861422; x=1798466222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=;
        b=KjaAgqfbXwhtQ1D9HBHWt3ZScBSylv1E4BVRsgtVnALvt7zG56gYxhXcsgVkCoy/Bn
         QdJhUjii+ZwF48fbclu22oOyPto/uzguGi6oe/BJi5YUhgNWMKeJA3hRaU0VHetifetf
         FkBKtO56d4Q4OYVEXjMCRRLT0es+sd5qyfgE37oamohTYLNNVjitGRULCVtwOBA6uoW9
         t5qgfLUOnBSM7+vM8twSXdxAx9JcnSJjt+Bv3HgEsgUfBnWwcT90eFp5q8OLPTp3JdPH
         Re+8LuFIUVubEK2VPzMge0u1GyT+mYlKKoJ459Ide2dkpSg2HFiggJ4K8HNkSLkHqux3
         IUPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861422; x=1798466222;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MomQveXWSeZA4yybqxrA8fFahxtdnMC3NZZXSMb/wy0=;
        b=1Cjnsqautoh9YY4ZfebgeTNyt4OPARO0W3GJbiryZSpfPDcSacHOFLm4YZMFc1iTpo
         PIKKwsjzVMc6VRKIE6VSu4Xi+WH5xQaWt4AKPBlH8B94Kiz3/iA7ChNJCsOzZW12cSW8
         fHzq6pKTY+95ceCToe9UQRYEVrLASo4SIHe/5x8gjY0ywIVK9+g6xsbFV9eiVLjn+C9X
         MoX/13Ba6DrOS7dkJhF/bcp2eDdpEQtFgksVe9TT3MkbMAeyENuw3lKb27idUyCv8Gew
         oxZIVV23CCbdcLd+OKN10c7aJWVgKPv4MgfN1X7hwi57Fvy0lRWyYMmU/rXjlCGs6LFp
         MhGw==
X-Forwarded-Encrypted: i=1; AL+hErEHeM+foYVPyL/Y4tpW68yLB0eR1YLBoWz99DHSIui6VNCxqnAVS9jB4ibnkswCuhm9hyDLJp11XVIrID64@vger.kernel.org
X-Gm-Message-State: AB4q+uF12NMuhknQP5ZVNWMbwYDvFZqMHPqu7BZH1ySki7lPg0LibMQR
	K2tDXzgpjnkXeJmsaF41eN9bwRQhlz8EzsLwgyEWkty49e6cRqhkjrMMfEBthC94W2MahI5vhXO
	0535npgVqWAQQ90PkLCqgPXXJjLDxyRxrcWNUDFOzVIxzwk8XhN/EC13xtbegGCyC/Z0m
X-Gm-Gg: AZFdTZcCifAlPMmrlIVfTDFjpI3LQ/rMFzkkawgv2IlTUvfAOh2rjdnxUfQN97fy3xq
	PcMdN5bPAwNgMR0HfYrNsMdTYzHp7vfOuLX7MSIQ49pd1XL1TVmtkfDKUsT7rxDh1RJXSdyrH+O
	pLngzNmBDxNwq8B87rdAVjbZp4CR9ZcCfN/+wIlPd29gBv+eI6XtxAIcLsbhknp5z3zppldlTie
	oBlJFF55GJ0BX2qXWRUL1NCOKycv7G1zxf+pvEHJnnLJCLng7wnWhb1YbKMvZNpBH9YByoPql9C
	ki1srSw+PGjVoOCwt0aTMDC8Ht1bpVl9+Irx8NQyEKlGdtLrbXrzi5dGt76UpRwYeqLM4Bp5cId
	QHTz4hdd0J0ubhIwF8FmzrI2jcF8NJ6ojZQcFkROkzSihPTJoPRxLreOYc8spe/1/GwvC1GMbzt
	LLPIcw/g==
X-Received: by 2002:ac5:c92c:0:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d89ace97mr2180793e0c.5.1797861422172;
        Mon, 21 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:ac5:c92c:0:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d89ace97mr2180759e0c.5.1797861421760;
        Mon, 21 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm172117666b.84.2026.12.21.05.56.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <0ada7810-30a2-4b49-bc28-84c6823b42ad@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:56:58 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
 <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
 <f187d525-b1bb-45b9-8e67-f698f193d93a@oss.qualcomm.com>
 <ms5s5dsxhezo45ocukdzt35f3skll5vabujedgq4u2x5wt6465@pw65twmurhgu>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ms5s5dsxhezo45ocukdzt35f3skll5vabujedgq4u2x5wt6465@pw65twmurhgu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: pJNewoP4CARNQLx9aHjjqMnzO6rFyG22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX8MniGhXDowzj
 +AzUlPN8b4gEcRUT0jh8hHGpTMio1YajjfnLTxVCIC41cZIGox+VoV6Nzla6dWHjoZgP7wk48zd
 jF9PDDzYLgo1bmpkcL2cw/Qrbnox0sU=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b29302f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_osyULriQ5Hqjs9vNf0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: pJNewoP4CARNQLx9aHjjqMnzO6rFyG22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4sFuxsevrdaB
 t6oVXiLvM3UdU3wKyiZeCPChtq5ShZ6U6xXVeyhrMKJsJTRCug7Nnxn+wJvh0p9jsbl72ikC6he
 mKbYCndo4bNe9wB5qX5PDhkqidP0jwousojoy3g5V0vUPOY5/aJ6dzVIb+b6E/Ms+LwHxgW/YCS
 WwRxE4W1FczQPL8AfmCbpSbqIJE/q6tFo2D7jv/BqAoTGdvLZgojzMSoQWfBmWpO1EgV1WiNyGz
 YsN2snZ6IcACmK1Vesj84w6lkeHXZyTa8r4A8tbf6XdTN9y/kZwOmRZ3ZTIDsAzlDNW+git5RnX
 9d9CLJ3GBURVf5A8JwogEth4BuKjJzmYat/U7u1uj5noUpVaF6hVxdJFhe803DPFxYnkPYi0wqR
 Iy+xAMdT6jcngWZ1S7xOYvci/t0NVYqjzATYlchPvVYLLav7T6FLfCe+JzYn1DKA4FVa4dlOYfy
 PeV8+lZnASvKhmpaTog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

On 12/17/26 11:43 AM, Manivannan Sadhasivam wrote:
> On Wed, Dec 16, 2026 at 04:33:16PM +0100, Konrad Dybcio wrote:
>> On 12/3/26 2:55 PM, Pradeep Pragallapati wrote:
>>>
>>>
>>> On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
>>>> On 11/30/26 3:11 PM, Pradeep P V K wrote:
>>>>> Mahua reuses the Glymur UFS configuration without any changes.
>>>>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
>>>>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
>>>>> platforms. Also update the UFS PHY handle for the symbol clocks in
>>>>> the GCC node.
>>>>>
>>>>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>>>>> ---
>>>>
>>>> [...]
>>>>
>>>>> +&ufs_mem_hc {
>>>>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>>>>> +
>>>>> +	vcc-supply = <&vreg_l17b0>;
>>>>> +	vcc-max-microamp = <1200000>;
>>>>> +	vccq-supply = <&vreg_l12b0>;
>>>>> +	vccq-max-microamp = <1200000>;
>>>>> +
>>>>> +	status = "okay";
>>>>> +};
>>>>> +
>>>>> +&ufs_mem_phy {
>>>>> +	vdda-phy-supply = <&vreg_l1c1>;
>>>>> +	vdda-pll-supply = <&vreg_l4f1>;
>>>>
>>>> Please move the supply assignments to glymur-cob.dtsi (I think the
>>>> microamp values belong there too)
>>>
>>> Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
>>> Regarding the microamp values, are you referring to the host controller? If so, 
>>> moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
>>> supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?
>>
>> Hmm, I'm a little torn on this. On one hand these regulators
>> go out to an external (UFS) chip, but on the other hand they
>> are the only ones that can be used for this purpose. I think
>> it's fine if we just put it in glymur-cob then, worst case it
>> remains disabled.
>>
> 
> That wouldn't be appropriate. glymur-cob.dtsi is used by production laptops that
> don't have UFS and these regulators may not be there. I would suggest to keep
> these supplies in the common board DTS.

Sounds reasonable

Konrad
