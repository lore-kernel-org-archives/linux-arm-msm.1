Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204078;
	b=Uw+IxEZrEQMhGiI/78Wuyy5YE15aPQbWjMRKMaY8pjzjxL9EHebH68f1l5icwc/U/2Qp
	 fOStlo0ghSLoZXPHgvqWILJv5f1b2fDvZOYYLMV0OUmnSglt1FrnXPtf1QDaKloEqU/KG
	 D92OkYdWwwpobj0PgzH1ib9Ik+XaDOBwIP0MtV5osbIBWg5U+8rg4x6TaGSnUp/rzJnab
	 26sqIQesjiqGI7IoGgS8ZhXSFvIIQvKOg5PjjTWYAMle6fL1/NeX2kJIslVo/pPQhx7Pz
	 59aYGKjv/Rv3ZfQz2PCbpsTLctEe87WWCkKeGiSpIasf88gEjcd6mz6R86MpsEmR+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=;
	b=YQdjnoEitHJhIyYB3iBYLy4N1sUZk2Ib00c68lAVwAOLy2FQanwkyHNKLzk14qBhNRon
	 Gdmsh6nK8VGP7zhkIU1yLQw9//T4DaSIUSi62I+fh1DrZjhEs0yIg2O8PLBMceprfOdEk
	 /hSoFNTPQ8gdpzWAS73MG2kK59rwhP54FzLT0LBRfU+IUq+ktzCqE4r/exYTgXvVLzVli
	 tQeahhvWebnqgvfEas10Gzt8bS89vNklzgKcVOCCaBnvR3jPwbb4nqgw6bc5G8Gwi9s7q
	 byjeQ9XwzPSsyjN0dVKbvJCZQFab1KhKvmREYSxFkSVe39Nv0ZzJdsCgKXKHlcN4U/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5nP60we;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fiZWDHdj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FB0606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5nP60we;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fiZWDHdj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCqE1566422
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:34:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=; b=Q5nP60werEkvwwEA
	XsSSeCLW5YfxImAsiEnTkrgXKuNhsvC46HcibSeC/7o6lJ2uwAwX/LgPggG5sjlE
	vhOghI+TTNfQBKV8ndckdlEflhmhWEonpbIYXdYEy6U8GDj4/roJWF6xvngmRvjL
	cwVw2p7QM2W3fkLBk6ZuQ90LnTcpEbqWFk8f+Bg3GaH6rzO7k2W06yWfQszDu+Zk
	cXp343+ICNT+AxlLmjFwrunsp5YnFDvYP1ZkJ5ipX+ECiueS5mKAWrFzI1SABnLg
	ATkJm5Osx9oDJGqTO7dSjet05PTqm9qG+i2IzoYbjy26y3xUSZxHot9vduu4c9EL
	0msutg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8at9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:34:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so26749611cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204075; x=1796808875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=;
        b=fiZWDHdjn/wOR0UbyoXKR3TTRxlJ0EeJ8C+RhCKc0SbMKkmVl/RUkBKfOwuJ8ar5yA
         3cTd0euKynIwLidxA2tfViUMogucM0GUZhrEbBMTTNvV7uQWixVlOplq9LoxeE0BqnL4
         VIZYJYQzDXvo59PXFE3YDVTo1n0ot+Qhbdcu0/mExOlvgHaF9v0wiy3YDbXuqinF27zg
         RjNlTB801tWJmaFhf2j50hYtRsf7Ogwx6lIlMayGLOMyf/tMe18vBagvahJupoLovY6+
         OkEAFQsAji23FK+p8Czee2Vgqb6K+AYqf433vKKs4x9nCMExpIhzjphJ6y1KDwsc20F1
         PYoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204075; x=1796808875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=;
        b=lmfebfGlbTN+gLMrg+32QrtmMBBVB5Eh64jURWICUU76cB0228thmhuFP7xdUAPPLK
         qkP6LlInKFafyzp3fwpoh+Ymr3C38R0EEX7MadYcjhlrtkhYO1LHslrtZQ8pvq9DT/az
         6G28IbQuwZcl/bgTxx5PAzVT4pxk7URLbTZNTpSTNn/0CWCwIPhrrtvGYTvmgQDp5Dsg
         LFP3Ibz7sYBbeHjST8I1jK1Gdd0FxHJd8SgVOfB0LsMxr49t6bv2Zg4irbEUJpZblpAR
         KrQhYlHRagEz1S9kyR4Fb423HkdQ3oO5wmFcHuMfPFCUQeZmGYTUWaQJ05ZfRXUczfcw
         hgFQ==
X-Gm-Message-State: APuU4Z/VBGr3UQ+ioIpdlq3COwUaTU2kGhZ1B3w7iTrJ9knPx1AKoBTn
	pIpp5Z+2WvUfRp6WIsxmm0OgM2X+5e3Tb1StvV9SBQGzMLHSDxmE1q/Otfx1VJnpPA5/GxELdZW
	1gDNnQ9PUAEUbPW/6+ckEVi/PqiN9iLRuUnO7kXMJuCgHnVpzzVRrDTInFVfjiTgBhb5r
X-Gm-Gg: AZFdTZejBkVy4T7boXlI8H+mf1mLbNrDWeIxyjIrVLTereRNGMeGzZdwoJEfUUbbeVL
	/19m3wEldKD0cekv3jGo5FFxZgxS6qJ98ujy8BNQDVhytKmzfuR2nPtuYZxKh8pfjLP6OZsCclw
	Vk79qMZFFQuRtEhoWHG9U5fhzMJcY6cWPymK+j0uMO6M8VHCHTjfts6W+6xuZxN+yVRFJh+VP42
	dJV6469CbrH22IIBWI+yNUwjI7d6+GPmtXIL6StG73/M943m+AwHMKnibqxxoL7cOs+88VR5ZMK
	oLFTbP6odlmLzfjfsJSFsjf4O7AMLgTIc0z6adsVg6iRuI2DLkbWb/5xtWVnSyCvUwITfmusaNn
	DrHkWT7aRnZW0W3DaqVp2KzlRnXR7ib2SQmLRHJ1lP2QkbJQy8dViGMTWhfuuMsjWdvyVqQ==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr588531396d6.1.1796204075247;
        Wed, 02 Dec 2026 01:34:35 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr588531016d6.1.1796204074849;
        Wed, 02 Dec 2026 01:34:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b03723bsm1310453766b.87.2026.12.02.01.34.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:34:34 -0800 (PST)
Message-ID: <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:34:31 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXyLJweL16Ln4u
 Gq5zecAq5iaVvI5TEh69SldaD/n/U9BBeFDoodHHTWVtcGfSsCMr8+rQhCIbQArUf7k55c7LU2q
 /QkHcCm8a4kz6bm1rFzmzQ3q6wS3TLE=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fe62b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fmVD6mvdgdatrdQPAe4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: JS9at10LzUvK3kcjq62c6_ke3JYAkFFb
X-Proofpoint-GUID: JS9at10LzUvK3kcjq62c6_ke3JYAkFFb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX3h0vdV69ddNZ
 OR77edI8D7C0IQ7jyUGSR8yW4PJql/AcEX5UL07IvoCG2r6KZfzu7Z6fyvSlZ/EOV4BdWDTf/yn
 QkFJRiBQjtXUOIma6ARif+Td1/0PbA6EdlXb9dr+rj57nbUO6ch9bDoXvhkE+nt6w7ovtfTySdA
 5qftFVGqUZuMJl/EdVXUP/kbeq1vjy1o5QxXp/WYByf+zDCFF227JX/V3QFGwXw/B/tDdmhDZHX
 9rop0/Kiy8Uyeq3IDaa4JYGH/tk3KGHxLk3nSlnofI71wBAf1lbLxZY9VfWsIkL8PGkY27YioiX
 6M34Sroiwj/VZ/m42QmZUwussi92n5YvRd0gDr9KcdYFer7nTWbhj3V7OAHuNlnqn7zfpARgMEm
 yshYbZVYDmnGY1mjNc5A2EYaSUiFKYBrfA8cnC2BwlpSKDDPs/8ZDz8jyAblvFbOVUlSHniAmHf
 VmZROJ+48d7blWHisJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020037

On 12/2/26 7:57 AM, Krishna Chaitanya Chundru wrote:
> The link between the PCIe switch downstream port and the USB controller
> behind it reports a large number of correctable AER errors when ASPM L0s
> is enabled. With L0s disabled on this link, no errors are seen.
> 
> Add the aspm-no-l0s property to the switch downstream port node so that
> the PCI core doesn't enable L0s for this link.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> index 940a03732eef..611e3c226d83 100644
> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> @@ -549,6 +549,9 @@ pcie@2,0 {
>  			ranges;
>  			reg = <0x021000 0x00 0x00 0x00 0x00>;
>  
> +			/* L0s on the switch DSP <-> USB link causes AERs */
> +			aspm-no-l0s;

Is this related?

https://lore.kernel.org/linux-arm-msm/20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com/

(please also see my reply there)

Konrad
