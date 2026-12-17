Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503405;
	b=5P1Cr2h1F+ejtW6Qr9yhmBBfK4AYruu9HyfRNZ/5g3HODpXP6q6hzaovtLwstJAAczS6
	 igJQG7CibPHxKvMr9wWs95yjsvJtgW4eFvJJqBnd1FHHbYezZb2p/lc8gbYiGzmb568Un
	 xsw8ouXtgXY4fKhVbK52PJKI0F3YtFCMxbf5luecdIHi0LipabOi8RuhQ55MeaW96b9bU
	 Lf6AXDtG83PB5H1pqtmOQt2QgYeuqHlMKtm+Wj1rh9gLC/HbSX61+r+wo9BJFZ36P3BmL
	 dWHJ2aXkfMS8kD8e3Ub8MHYuOcJ+Q/ntpNtuwtHmxqKhmmiQBLhMi4TDqu7uqA5v1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=;
	b=1LpFWTMYIJXTUMhy6JU5vVmyOl6aaHYlZKcy0bftAOWMv5oMsQl9Xa27Kyg535M1BkDC
	 jwQDHusAnpbcHEqKM4eCujTh3eXEVOwRukcRsAYABNmGtOqRcnhBnW4VuAf3W0ds9FMKP
	 qGMyzM/c4BpKfela2YCp3BEkroJyWMTIHgf1mgDVWpfyR687xhZ6afz9tIJhPRwgbqQ68
	 y3/din6JTRf4jBe5ULNDDJAsGtMh6Is21Yh1PdisPEmmWMA5B3xOD3bb0aVjIJj9LGkxX
	 Jpkh0uJvlPxhxWfP/zDpE29Klc+Xhl2idBL+pY0AgJQVn7kaz4cmYD7tnrSR7GkAQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ea1gefqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUy0xP5O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF1D606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF1D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ea1gefqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUy0xP5O
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTGX508762
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:30:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=; b=ea1gefqhFVdwSPR7
	ap+UuR5Llm1XPpsxZMP79bSTj1YxmLu1J0jTm825/vZAnmulzcWea0OqywyeA72C
	0PW8hHnTkq9tuzFbHXkTqvB2mjTdsp2/m6ds4C2x0ofmugO0GDzdffU80gn9oS8m
	np7rG6CzsDDSlb7yQfd2nJg2JJ5nf6jhCJaZDWfEM6Cjbot4yc9w7vIpgVy5+qJt
	+ObJ4jCDJEXyuqWgKXaFjWjFnuhuQVY24xiqzu6ygRsSY6P92TGoyv/978nSbtCT
	tNFvDs9F78mFRctLEzZLRCiG54dsTDqr6Gb97sfRAkDhF/5NtVXaXQssvRHmazxr
	xdcv+g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn35ds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:30:04 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac84f7b7so1646621cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503403; x=1798108203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=;
        b=gUy0xP5ObEc7P3o1B/pPDbkzFhILtZD1tqGLDD3nRR9MK6iADNNNxzSuI9WjXLPpyV
         ro65pu8wf5R2x1cxWaAXAmwQZcKgGnFBUrNa18p5Cy/CKxTFg728X7vXRidvCQ6sQ3d9
         Ot6C1rWMIqAukItxsaEpstXBtd2S6a23ie7nMgsyGN3A4cBC1b9NYMi6s89l75K7Otb+
         Vf4mQuZHx8RykEJQfGDBiyQyAyWa7jaVuQdXlKYryVz3AOaUELJt2QdbUCOQ17fTEHGS
         4F6PPFTP8YWAUL/hz/uM3NQYLgSKarYtneVFxFqBnpc0wBZ6zGmLWOJgpiWohrNwD+Wx
         zA+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503403; x=1798108203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Krocar+5kTdd8k2ZW2L112OUXGV8BnO+wCx+A/SjkkQ=;
        b=FFRBSQehTSfvT5MyNyKYNjDKdxQiETLpULTmDyNQGUF0MwAEcV1SQXhBiBAgOwIYvf
         IQZcP//BsAGznBkTBv35A9be263kODCkiJAHySt+HyLaInQCfYSQI3Zqgqe+XdMPvimz
         F8kG9etd4YSCYMnGPixdMR9R4eRCkjAvkiGZrwtPaUsUETnTZJ/KwUa/hhsAKPOeUsk2
         I7DO9WmqRPGbJLyqaPYS9eD/je6R2LzkLTk26ofBE6S116FkQa+LSHiP8CLWP7JAmwFu
         u4kbuoCouDp2i1E7kMUDYT+wh1LhubVhLxH2R+PLjwDyWHXnltSWU27N64TTemH5P6bW
         4acw==
X-Forwarded-Encrypted: i=1; AL+hErFMdxBVCA6edFFHQ664kEk3e0Swk8V0QzmHemR4HyoIywLnrEylhCmtNzBOz2xZ58HVZmajq1TFxjfoyy8L@vger.kernel.org
X-Gm-Message-State: AB4q+uGS5tmzdt9J+3fks/eVY4vIMd57SKeLPkuYP9AVcH8GiC73KEAh
	XsKJMQD2YWPywSuTeLHHVy30pRHa7vI+JvyFbij0nZy5KppJyGZkpvXiHJXuVBv9WwbIn/X3PP5
	5LaGm7Pxcyx3vFLEFx9rGKP6pkjipDRDYUNGLw0MBtzw66utVsihqeONeowf0CDmG3zHqa1/BqP
	pa
X-Gm-Gg: AZFdTZd42j807qNBl0Bz5uChA6vN+QcQP04JflUjG1c1+WCPjcdhoB31F4e0/khaMa1
	6WA5ytf7owWqs/v/6wgop8x0BKfw501QzeOr0t8JMNAQi2PDjsytbzrBZeeL0yfTm/IFU005ocd
	udEHOPlg7DF58wqz8vUGqwg0/miv6Ad0FkqTgQ6Frq9cxzxxXTP04mduaHRKqx2jdsvbCY8h4sA
	eJrWDQj5dfncuEAthJKMfqcDXya7QkOmpP7FdZDYXvV2B9Hy7kh7gs4tQm55RJ+vfxnIGZZj4N1
	eibFSeyldXb3nrehQvY5gDc/OHb5g1OTrGX4mNIkjRlzu9NoUlu29uABNvdEN8Y6VIi+Fz/tGMi
	5Q51MAFQAlF3OlCaScIZZg/sPPJmZVZ2gkFnJkK1UvJ3L0xyxDzTmwMtLRn8921vVaBR8YNJb8V
	vV3vCleg==
X-Received: by 2002:a05:622a:e308:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-560509f6055mr17744181cf.3.1797503402911;
        Thu, 17 Dec 2026 02:30:02 -0800 (PST)
X-Received: by 2002:a05:622a:e308:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-560509f6055mr17743741cf.3.1797503402292;
        Thu, 17 Dec 2026 02:30:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm159912066b.25.2026.12.17.02.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:30:01 -0800 (PST)
Message-ID: <188ed936-74ad-469c-a04a-d677a8d83a73@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:30:00 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: qUp-0OZZI7f0xDYBrtUG0pGsvw2fePq2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX1v5RDsZFIh09
 eDOaPpOWHhFA31en/cWuDu+YVNQFDdxX2gvDxAWwL06SlA9RSfBI8IUM/ZAtP+SdtPNJsrqAN3u
 eQMMRjgsN6JUVKUFoHXdRaPPC1B6OiddfEa9esXTV4Trcv412kEZqzm+pJjnFsWcTWeZEvoHBm6
 DrgQD+fiy1Oy4YbOLvlW1MZIJ8B3vhyaOAT81B10lRThjvyLDDFh1L3CvI/0bekHa9XYkEe8DkT
 IfWAjLhFKMgsxTkGP3mbFcky1fWD6lnwdaCCoTdmwsFzJqrske1+tQ/9lzkxbAgBvOOwpZAuNj5
 ivjGz7bEn1clz86Lekz/nrkBoBo8URsAVdaCZ8HbkpYCCpr/lLvjQu+EYQuF6ILTJMTXWlUnrNz
 R4K66V9Dqo7xD6B2M4ohnL3NhO5xvu8hFMhRL6o5gAQShCZpH5OiZUSyP0/AHZhykDIOyBlbAOm
 d7wxA0p/LzfiytQSuQA==
X-Proofpoint-GUID: qUp-0OZZI7f0xDYBrtUG0pGsvw2fePq2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX+4SJqF5FbZpE
 KR1xAX4y3clnJUNPYebl68hScIs6TbQ9gRuReAle6IoGD3NYyA9DFaq5m5FMlZYHVrocAPa9utx
 5kxEOkd2W6cX2FceVjMyuV24lA9wyQ0=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b9ac cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EyaKNtefXHNIQigzVS8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041

On 12/7/26 2:18 PM, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
>>> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
>>> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
>>> (matching the existing gpu_mem deletion).
>>
>> Why though?
>>
>> In parallel, I found that the GPU mem region should be the same too
>> (i.e. undeleted)
> 
> Only because sc8180x-primus.dts currently defines adsp_mem as
> <0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
> 0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

(0x96e00000, 5 MiB) is video memory for a change..

Konrad
