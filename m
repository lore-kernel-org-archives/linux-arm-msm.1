Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140403;
	b=4mH9r5Ro6Frgel8gO8JpikDYP7ovCCmRkd8X3xaVouAlWDQc2asV8UrdcBCS0SiAFyBG
	 I17Bzxf/P96/h7XrsWac1vcLUHsy+BPqz7jhx8wpJ3W4+Xmwchek+tgRP1cv4VGLEN4GP
	 lSeEjcShGeJlztpvq5iDqjYJHckmyq414OLqiX1eN8iPc/0qjnVscTIDPfkZ4AwIs5ssB
	 VlwWn+B42IEPduPOMwC1KVmcuY9Ur9qUtmG6ueh+uz+9xS0xmpgAPQOlId1iaHhphrqFm
	 ulCjXTc1ilKQKNowIYBe7dix7amkaKcB3ADDrHovg6zKe4+65xHIjWfXRzI8jZSgZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
	b=qkFLvrCbx5iQ0VtggfdYM4JZiKoNlzaGV/h1oc6Bp5UShYXyx/GjhMFWLlE3grFS0Gos
	 L6Kp1wplDUGs1JGRMshDgehXgfvxt9MAAsNIiRnCXS1fict5GxfobjQqFqtxK6r1eZ4C7
	 JBPk0oLKvTCEGVdOy0Ax08RHn1eYoqFog1AulTpEaexDXufvnZ+G/C1QSyrZfF97lOaL9
	 0mKqVn8e0qD6pC+BQXqIi8F4yBM8EocrnrT0hA4Y0luEpPSuEuCnvP8+Q+L3TQHiDPkIj
	 ykvX09KIE4xQk0RJqJ1VBkngDRS0LN7wZR5Wto+EyvYjIax4voEEld2pTObMhiduIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nSG8GHTf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMuTnEnu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E93606A331
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E93606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nSG8GHTf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMuTnEnu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lgh085487
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:53:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=; b=nSG8GHTfR0h3TonB
	wRJi38X2+h3FhDL6x+X0BPUQBQNFY82LGn0QPpw0cp/iWttRiicVLOsFpBXwG6kK
	6YI6/aGWEPiXENJp2k9tdY8QXg8ocxYZCX1SkR92ETYnjoiOeYmh8HsEcsWlWfE7
	qcgdOrz28ZfDwAyjsuEVeQIkqew4oQYGTtvtq/tKHVqB8uBCO1P227f2lIR/DWPp
	yh4sxNEbQjYXBpkDnIuFHLquneCOOJLPgcSLKNwNb//CA/TQ6USvjdm9mZDPsMX+
	WdVg6MzcaQ0FoNY7TzWzyyfOi4bDov+V7wIgKHXV9+ltyBZwSwDWR0I4M8Hy3Nt4
	SYaudg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7962q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:53:21 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee433ab272so560737e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140401; x=1796745201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
        b=YMuTnEnuCJkYLOm0HRwR9s0j06jiifAhjPblMVB7znYHUM3S5Pb755OlZ9HhJS90UU
         f1vpQAmHsnN5+nF7v/9UdSQI5Kqr6fISP3F4xXPEP1AdpqI8m5LuF507aS/I0cxbnYg3
         dEpPB1PungJEVfNlUmh+IUZyrJYVTS37AjoZbYxaCgofk6IIFpNRtIut07vcL9SQoOqZ
         1fQ5VAHMwlLfhYIIBj2H6Kn/aUOS0Uppbyw4cIjh5uo9lrD6MgMXbD6Vf+JkbeGgRniu
         Uti/kpDSHfGDEBpZRhBYlbwMmKQbi9yix48JH/t7Cq2eLsQFYlsvVgBUKKzRyUvGK3+h
         JUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140401; x=1796745201;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
        b=gofOYKP9DMrXxEqoRj7s28iUt6DJtwgSu8+0m0YKiaqYk3PG/lDpZUcUKdfL2pJe4t
         xqjhZPsq6LbPseCsI1/puDHuMqLWVJOihToGC77yz8YnWzXJHc5IcoIZbnYHu4Wr77fZ
         5Kyt6xxVLvjHETzqHqO4UKWqbfe/Rkvst6f9fN5BjgWJSA+QVpghilNlidow9qBsxPLd
         Db/qezhqEGqZSgVVVAv352SVqy5McwdVtVlSykLyggzQqUO3tjLmFd/GkUE18prnFMd2
         A1epulYG/a7neSiaXnm8Yy5IYlejhhMzqInXuhhZy/pnddIXFjIY5KenH9QOHjkMaiGm
         QJ+w==
X-Gm-Message-State: APuU4Z9jU7Ms9WnPBeapMYevM/pCo561ChUUSoCTpXLT8PLjd/BtHHUy
	Kde8orizBx3jjaDwfyDCG7y8kbAdI15ReGeXzi/QTRPTT/PhkWT4lRkTksNfkEhOp7f6mkAwFxg
	+DYEyQjsOoh9lAustvl2ba/J2LJSMWeVXNhz9dDYBmWZHdZihsSkBCDRaAdStk2lskPIl
X-Gm-Gg: AZFdTZeRMGnZOdr5LUwOsMAHrn0Jn765mNM6RS2ThqjvZ+GKgqq3G/DOXrMWDYyQQ9l
	MQBjxpXCq11I7bZJ/5gQpkCgVHUxjuL0/UzXsnLlrHWiFO3d0s1/hipKZZxBeioV+ttGQwv3P5I
	FmmIQ1flv0UimDcilBWIzE4Kq6hp6edDUJiwtRzE3BGybeF3QdudeNk0pnSsKxOut0yehkBXHFD
	7WHrCrT907VXIRdqvcKYMldPxE1Rip9JQyURMs9+N8wM4cPd/3syywOUdg2N8M5vF62vG3QMiat
	w5/O9p0r7PDZtq854OC9bu8Uab7pxG/ip+PBYV31ysNfp2VoVJUw8vkhGZswqRnHu67xHOIVYIi
	sK6J9O32bcACpkuSG6u6k6uGyYu5RIcz6aTxCU/UtxmRywrDsMiy8MhdZKwjvALQZhSP1MQ==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr27356758e0c.1.1796140401255;
        Tue, 01 Dec 2026 07:53:21 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr27356708e0c.1.1796140400688;
        Tue, 01 Dec 2026 07:53:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:20 -0800 (PST)
Message-ID: <829615e0-78d9-4627-a5aa-e5b4ce481acc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:17 +0100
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
Subject: Re: [PATCH 2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent
 gpio70 from pins
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX2Y4ZokKvY5M9
 z8WCxSZ4JKZvQvKrKr5FMYFURd+7QX5vkoLZPcc6wNZ5StEaMPut3BWOfYshj8+iWUsOqdclaep
 huB+0jTTwrVO73+ncw8ClJZEGbWgJ/AqYHDVAVgWOyH+fCUZRdwGXhzRweHrGT1bH9p/EcwoBUx
 nyka5s2u/ikyT9oY9b0HkmKDy+zGE6zNIy0nd4s2i1w05cYBKAhLLtD4Qm1AZ0Snx3LUt+va2mg
 BYokTUTgoGPyGWdcEEbRdjDX0f1aGnQwB3nbpK6xIMuChKDcSzSOiPQ71xS9uu4VnE/0Gq1UYxR
 eUzn+bPahjGic4OxMVyTPtwlqTHw04jOB3Qhk1gqBDZU6U1p4Ue1nKoEFwyEbErFF3sL43siBXP
 +JEgejxgU904IeU3DfHmcElo8SKj9mvusF7E1pNXH9Ug9cME8Z6o+SoIIOHaeZj4CPrKGOfiuMJ
 lJPKJ3tds8c8HQ+wlXQ==
X-Proofpoint-ORIG-GUID: 6KCaOYBVEEMKFWl_ylzxpbDvevfEBGfg
X-Proofpoint-GUID: 6KCaOYBVEEMKFWl_ylzxpbDvevfEBGfg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX+9EYGeA04MCH
 Oe7BF6iW+RfObFWAYsrzRg7P6CcGmYQ8+mvBGNx8NBFIdr6iWhnGHmIwqArs+W0BahFABJqwWGi
 rp9DWsBNUmba1GegRm/uSRaeT0kxxjE=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eed71 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WXqYKS8ebPc6jmLwtmEA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The IPQ8074 TLMM has 70 GPIOs (0 to 69) but the pins pattern also accepts
> gpio70. Limit the pattern to gpio69.
> 
> Fixes: a4c54f830da8 ("dt-bindings: pinctrl: qcom,ipq8074: convert to dtschema")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
