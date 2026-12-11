Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983147;
	b=NrG+IIBb9oJbjgSot24E4tNMa3Qki8PrF1NL+X1I05DPkvSEv3KV+5YtiCkwtnXjEqnk
	 qrUTNkE62kevOzy5NfO3N9otF7WJehB0fjvPp39VIF4WXRPHKre34FZw8V+64guhFerHs
	 Nfw3yWPnAraG6LO+sLdCNg7XsnhTcEf/g31ECb+Tpzwlu8yzJbisd1euvwPrRgNe01Av9
	 dstjLtN7LKSrb2WOh/nS9XlXl99O69TFDHRSj7/vdCPENnvCeshlEDfd9fPbzG/132L0T
	 HR004RTpl5yCTGqCes7OIik7pZQajAo0PyLcNBTQC5WqGpTrOEhGYZVO/XzCVwjKkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=;
	b=UMPVwA0lGmHFDB4TUCJ973vC39tNLyobCTbFND+mEm6go97ChTUL83AwSYKwXDvFM/Zy
	 09FLkSFOTW4GEAwe+B6b/Ymp3yU0CsvR8tyVdcx7kO7R2tjluMOZF9Rpm2U5ELhM34Hsd
	 Nr2tdsMFvx8Kd8oW3/DpZ/ge+OgcXWuZLWZ8/Z5c+ltTqrF1oBNe+U30l2Vj3R26JNkfO
	 pVK+Oof7blA79xuNa39+NIxptxn/1ybAKH+1QQ5i4HAw3bYuoBqoxiQicyDBY4bk58TSJ
	 469ySKW4YvCVXlBc9GG+E6krHJ6yoDIRJviFjutRxTjLwOsfu0uWsXiCTIjGlek/h8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1uTerlC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqjbGqww;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6D5606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1uTerlC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqjbGqww
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVWN3513038
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=; b=U1uTerlCJtxfxbS8
	No6Yqs1J1ZgmrcljvmB4F46rotvojvV8EoZe5IlWBzsBX2a09/cRUoBEpY24rlXI
	ARRzx3mRGZfE3pM5LB07FWujipyb4l4TcjvssNcJWw4KEum/LOgGkDUFKS+xXlEk
	Q7FNWff5nwvDNp7aUbuqB1mMOfdBA2FYyY94HrsRxvY0eRC7tvd6t+xcjzH0FnCH
	EGTl8TT6qCJFh0wYa4GYVj+c7R3D62HhqNz2yaNhgQLhgxAkCO6gj7uuA0XHSrNR
	eHpWGNOl0qik8dr6eyDGvV4mJD2/IbesBHHlAmbwqyv/WQIoHF20suB0jHDlTuXJ
	l9y5DA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdas0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:59:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so2476271cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983143; x=1797587943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=;
        b=cqjbGqwwDbd/1FPdlltcXc0BVlw7nSFoxJqo05SpeMwp9tvqHsydOn6mm+HG1fqPpN
         ZgjUe3J6BotYIPaVbQI2z9v9WqnFbYL6pksyaEIzbXvzMJ4MRnTH5kyece+Rr9BTv8fh
         DYEFFrz6YQy5akCf3Xs5z1YTohgqkhXK8Lk6nmUVY/ca/QqnNbdBR6cdFSpBp/lFIWh4
         nFB8KsOI6DKzdv/by7JZTjnxF5gfXW+auzryHehhG6WhhSPZ2pQaJHaMEWBVJomxJvZN
         xAjqkkNvzK0cz3M2FeQiiv0JZT1gO+4zi1AeRWyQB1i+acayuugiAnjeJjd1POhbqKnF
         o/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983143; x=1797587943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=;
        b=uH7FtALXfc5rvHhfEY7m4qMjPdkx5Fmn9zJVBjXHycU2PsmtPxBLmsI0HJGj+SXdy4
         UdwRQbsdxKC+73ObKLIzAKwD1NdiNS4lCJvAP8UO06BPpxNy5jJybX5YjWJLyEYggtCO
         lRth24ljkfrV/K/WBqUPUNn3T8CjF66fodIEZ57xhyiO44EWagSTK7i0FgZqPUprxvNa
         tb3jbwdC4gLGxgyeABXpXlBfolkULW2tCAy5pYldQhAaySvh5tvBqNhHtiES9ujow6Su
         EqPlfciOHCTSsf0XLR6sAH/6BEex+an/3XNCKWbFCoOTahvkIqH0IafwYkpZdUlGE9BK
         IjPQ==
X-Gm-Message-State: APuU4Z/kdVCotQyAWC2PY1O7v2RFIThJPSMJLkfBM1uFzJQxfK6VezAu
	c4ZfFnmybf82qUTLPcG7e/MUr9XE+esy3yUx1stcmWXH82kKFL/rM+FZrRh7mNd20V4GiFHQQEb
	amWzzvbMjEVXIo5VFviwjOPTb7/WuAXI8rPmich8PA8QRmKCGu7VChv4SgE2Pa1tewbmY
X-Gm-Gg: AZFdTZcnAh9VJtq1UWmQDJXlx22Vdv6ir+6QifKgUct8QsnI1929sfWQ9IEQDVV85Af
	OOIRb44ppLN5VxIFTVv9ChiUtwOOdnxZNN4a4qPQqZvaGubvDuIjzg24ZOHvhISi/GEAvBvqunZ
	xkPz/0s0kBGVd5q2bngFyS36BdpQuOPm5SUeRftncTdD3YwXff0TKRxZQefGCtJcZvZZ0Ugkw/0
	uVILb4HPeZoVSOnlPLWFM842kmQ8kJaggkY2qlwXg+bNMRi5IBnzyQWq/s2HGjyuLcJ6ZlZUQHM
	3ZlPl3vKHNil75i9x+k5LC1CHfuGTCWukAH3GUMgSkBDirs3Xw6fK1YVkgvxXWH7tFo4tGzKQJE
	FdJyopYmSgjisiMX+Af1ASElfLZf0zlNWcrijbGnFdzM7X5DEmOm0kNcfFuJ8IhYcg4X9ZqU=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr7817341cf.1.1796983142473;
        Fri, 11 Dec 2026 01:59:02 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr7817201cf.1.1796983141974;
        Fri, 11 Dec 2026 01:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm63235366b.33.2026.12.11.01.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:59:01 -0800 (PST)
Message-ID: <dd9a14ab-3811-4fc3-966c-710eddaf9cec@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:58:59 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator and
 Type-C nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YSzM55dWSUXthbcnjGA04a7rkPg7Mk1K
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bc967 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=37nkqK6o7O8QifxbBp0A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: YSzM55dWSUXthbcnjGA04a7rkPg7Mk1K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX/AO0xq6x5ofq
 t3AB5pQTrT6xe8XFRHLyIzaOi/rZw4qGU9xFAkkccRzj7ymqHp3WcyVHbKudE2tyv0R01KMz6Yx
 ZJ41dM/cTJaobiEGJibaKWP+TNqqATz0TO7+CCJz45MvkZFToIO7kcfo+VdaOAW0+tSMcF8yvpu
 IimF1xn++d9fKCT/WFkUMNtQ5KmXApSUu6Bk2RYD9VgtMsCUbUNgD9tXX5DBMBqqq5u5GQg9ZoJ
 SdI+yeLKuLTFgacoLSOV+DVwV3+r0i6OAjc8aOkcrv9Afx4wds1SfBhd+y1Dw1xjGohzLk8kGJt
 PliFfDB6R1fmnKNTbcTgsuGR0Q53fry+SR4ie5LQ42VpXkAd2P7snYQMtp8XqQc8WzdOKRlDIph
 n9cNRm7m1JzTseFtis/ayRQ973b33wOTXgCMb19Azk1xRdaqVe07rYKcp2pbpeDbqNpk66HlCOA
 7mJiQ7mhOZ7TyOLYdhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXyMJ+/iWMJ3fW
 R9aO1QF7kQhnxHV+hOBpvUR+eVq+VtUtec9qlNic09pcAmqMI9QXj7t2MgWms3K2oUybNmKJau3
 NS2AEdLJ5SOcBI2ZfxzJu0udf6L4s1s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039

On 11/25/26 12:54 PM, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller with
> its PD PHY, both disabled by default.
> 
> They are only usable when the PMIC Type-C block is not already driven by
> the ADSP firmware through pmic-glink, typically when Linux runs at EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/pm8550b.dtsi | 47 +++++++++++++++++++++++++++++++++++
>  1 file changed, 47 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pm8550b.dtsi b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
> index 74d23b8970f4..feb2395e920a 100644
> --- a/arch/arm64/boot/dts/qcom/pm8550b.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
> @@ -45,6 +45,53 @@ pm8550b_temp_alarm: temp-alarm@a00 {
>  			#thermal-sensor-cells = <0>;
>  		};
>  
> +		pm8550b_vbus: usb-vbus-regulator@2700 {
> +			compatible = "qcom,pm8550b-vbus-reg";
> +			reg = <0x2700>;
> +			regulator-min-microamp = <1000000>;
> +			regulator-max-microamp = <3000000>;
> +			status = "disabled";

I think

/* Owned by ADSP firmware */
status = "reserved";

fits both better

Konrad
