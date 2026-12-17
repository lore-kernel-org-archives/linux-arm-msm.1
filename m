Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519474;
	b=EWMwilj86rbsaFuPPtaH5+K/cfJLfuCd6onnd5moA7HgidfzjKIVlxYUp63LXDHHAg02
	 uQBlcNqJcXp984XjQKeSn483qx8PTBBQGe+HKWXv3kF79RUgZBmoqDl/yUsc+aOfu7hFy
	 1TLXvaalvvgSzZsCNtZ3KzVTPwX2y6rDsSpmCGF0/WplwhphP4GYnFZPk92c3K9kLkBcz
	 JuRgib5OHDTN0wU4XtJNXiF3Y7UQNh06XX+y75BKysljaGVpw1ew8a0bwpk8MBqu4fjkY
	 9d3xIUCPhjaVjaA+qocxtcq3qjlRHcGeUb5gG2rcmzmh4Y8U8o7O017YZt3ljnm0Wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
	b=2vL+BOvBOVYWrBqWCGYnqIiTiNXtzZx9UlP0d5jSyHKpbV/SzQphRX6dpFrGwzn6O0x4
	 NzF8xRavy3frLYfEW61hfs04DhYnRd3NXekt16ADRATMnmAO4QkUuCMW+IFoVoygArviZ
	 7WtjDR8rr+yU/bYnFbHaPvU9EB+Bf43ZKHhBbD3T0KUTs5l1yS+5eByMmalOFjdxEnF17
	 UdXuk5p7K7tMlpapptHkPvh89iWb2V0XBt2ynd+Bt3LoSE+U8pAiFJAQ8Za/BQblLMVDs
	 DV0W0vPtSpFhKuIZ2pBXFBcYXX0QQ+bXksebgOldfz7zT/F/bz/YQtrymSOuI9AAvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZtHMLVVH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B312606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B312606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZtHMLVVH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQYHc3289467
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=I0POC1vZbIS0k984
	ehTaNxQaoU2acWiMlFF+JbGllalAz8vu+NeYd1zCw5/YTvsiRqp5U3oQfWu5meOn
	QJxbDG6wwEIsyly5lg94X9wI4F+B9xOY4FFaQh4AXisfFjx49rgRW7j8mcnoGiGh
	HlgIW982mmclv02/jSxBip+SSj0Vq80jgm/AvJzD16x5deKS/sotxygEiUEfYvd1
	stociBVUaYoCui/xUr5fR7L4ygeaekTqqG/DoMP/eftFXV9WTp+guh1MNMT/bMjA
	vnZzNzJLqnwZpgC+Mfk+lyC8w3weuj90cmfDn18EI+vzh19YhAsnequaN1God2vp
	FxYJ2g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhs68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso35446241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519473; x=1798124273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=ZtHMLVVHCfeO3B7/gxULvM3khmwE9NN22fhRBn7jJwtUjyvBqQt1e2f9lUaf4qC+pJ
         wzmDzvSKQoATasKwDF97BvDxb7LQ/1Cv4MDzM+kmEUUO7UFBXWymoNtkMeIJxDFZRgbI
         jjcDS6cnqznpfp65iMiEhE1+IW+uvCzPM1cdMPAh/2rhHpl54dICHAjqZGA5SAZpnyyU
         BbykM1CfAMrhbnBE1TW35UvR2H8+RcCDW8r01yu+W/SZbTkQmS+1fGLQT1/WUdBZeSGC
         Q/H5DfUy3XpX/Yq4G1ZiA42cnEq5+gpMpZJoYrSSj7qw8rm0YY/zQ3MqfgX8qrLrlqK7
         bL4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519473; x=1798124273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=RRX/YQTa0yS/wSH+185CBZBLQZG/WYsBccH1WqNTxwqBU9Iklsdq68RpEEsLTDqqHJ
         TFG6YK2ur0sRX3JaFqvfHLEkmFp3XkZFdnFtLY/OYj+w3t7pRkk5KU1gUIYQPp94LPQJ
         suTwpVZ35HEuPxopidT4j7QCPcHemXG7mFNZs3fVvpj3RFD8e+ofKqCNCNb2bqcHz5Ob
         Ob3p9rZ36/TrcpPTyxW8A3c78Hv7vwZ+dv9nNkeYJ2e0wKpwFzdtM90A4l0FpsmKhEpE
         UDlJnRkru4We++0myyjgemtsbq7oRvJ5qru8/Fc7oJ2kxDf+Ghnue+Yp/BmE5yo//df+
         chaA==
X-Forwarded-Encrypted: i=1; AL+hErE0UG2OX7LqeQIp7yHFlLfJACG1pc7T28WB3vYEhFFXeb60oouCi/RXy7ek5jBvlOHQyN5dl5BXvLQRlalF@vger.kernel.org
X-Gm-Message-State: AB4q+uEnTNQjgpe4ulvQrV3pIHzUKRNN40Qzmj/ebz4zRTYGVRC077k5
	n9kcMr84QJ5NF8V78CtC3z5ut5xVvf22U0zdiPTcFPq/ojtI4Ho+XLgBkaZ6tZke6YdZcdXja9A
	Us93DlHbw4PWt1wg9oltxoTfYMSigRTuPGIwTgyDOXudIz86c/vKKO3QSUt4jttp1yihF
X-Gm-Gg: AZFdTZcH1JBaDNIAaHbMfbsTeMqz3x6lTA0xUp0kbSM0X6FA5KlMndKxPsrnKnqMXyS
	YRtX6Zs5LEkCjEzYnZ5EZ95IBQzcD+iiyAQzxgcv/b7kx5kCnzcIXJdniqLsTJEUaQDIkubloRJ
	TAYuWp72uLPfWTcERfBvIj8d6S32ZU+QpTis0mMLilleVTSa7d2Cwhn8EO1n6jwUekBIrLm+I8V
	tMQ6ykH14Vk7Hp28G9wBcCOHaF3Te1i7dXMZslkUnQaSGTjqUvJAAsueBZuBAkTI2OEeD/rG21/
	RmKaZpF7v1bFsPGCLCMz3QceTqJZIOrUCQZQPj3s8tN4MZ7eOH07ZJ7YnNQxN9YKwWZgBt09rGv
	MDSNbWxYAcv1oiZgrwnIIx4n3B2/EU71FR9XHrB6dK7rW3pJPNZVR1IENRR13OOGVarD/CZoAI7
	0/Ur7mLg==
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713159137.3.1797519472600;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713126137.3.1797519472025;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2923749a12.17.2026.12.17.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:51 -0800 (PST)
Message-ID: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:57:47 +0100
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
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Michal Simek <michal.simek@amd.com>, Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23f871 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=66ue7kCFh25jMv87FVwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX5dwhHr6/1a0j
 +P4DFbmoAyh4lVmBl0P0txXGEC3uh3rv/3AN/7++3Kr9PbFhT1JnzOQuj12ir16fmgELjypnLVc
 HfacFgbsKa7+reMFgunNiXoyM5pJIdQ=
X-Proofpoint-ORIG-GUID: Tz8DAfrjH-z-9uN4KFxjbipCsB9tTyuE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX5CFw6ewBSwAE
 Yky6NMIIl6xwBWVQmObm2jzKvdJC/eIYVy0lYU9CJwqRA9oVOuqyyvQRt8YT4sA/heR7+9BNWLx
 0y9oJ7FhtjMn0thHch5hg4fGW2GLrtqk/pF2rCshbc+7hjthJRkq0oCLIHXlj6o/zqNRJCBta4n
 jWYsquWEc85ynlSsTqc7ihgOh6cnu/UI1Qd9IHisFxyltWT2C8FDVMUJddiJy1kBLtmh1ohoNZh
 xkDIrc2Lt9Sx7ugRb+mQ/jnlPnwL7U3kbqH7q3QH2lN74v1gKzvTyi3X97xL1eOrK/CD9nzC1kO
 Nesz4+/rfT1MtYrdybEEiUpiImi6p7pd89OzE5PbVJBcfOXkmsjAmk361ZipiQV41pE/m1xw6jD
 xFq6pHqNWLZahA4vq1Ob57tIBzN29hgRSUo73vvehC0nLlN7EYmuyS7It9UAivNZ18uUocnJlZ4
 lHhCzB7zLndqxjdSfnA==
X-Proofpoint-GUID: Tz8DAfrjH-z-9uN4KFxjbipCsB9tTyuE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

On 12/17/26 3:55 PM, Michal Simek wrote:
> 
> 
> On 12/14/26 20:34, Doug Anderson wrote:
>> Hi,
>>
>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>> Konrad,
>>>>
>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>
>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>> FIT image to be built with:
>>>>>>
>>>>>>    make \
>>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>      FIT_COMPRESSION=lz4 \
>>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>>      image.fit
>>>>>>
>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>
>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>> ---
>>>>>
>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>
>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>> structure.
>>>>
>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>
>>> I'm not quite sure what's the subfolder supposed to do here - just
>>> hold the ITS file?
>>
>> I think so? Maybe Michal would want to clarify?
> 
> Yes. Just its files. But up2you.

In that case I think it's fine to leave it in qcom/ itself. If some
day we face the problem of them becoming too numerous, we'll just
move them.

Konrad
