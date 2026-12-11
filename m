Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985435;
	b=L5f9cY2dJILEJOLntX0uKu37x/4q+I0tgUEgdBoYOCdwxn+RQC1TCM+C2TNxnaLiPRro
	 L/Tlo5DusQksQJQXTw4pWn3f/tWRV9XTIBmnD6LatAjkLbeeqB8RPHzIEahkT2FkXdPud
	 AVu3uBBFEdzOBEx7ayXJrevbqhSluvbyQ6iLC6yGbMlfMcmI5NEsmR0A1cBaSYPl9K06X
	 b/R3NKSuVix8JNPJ6Mk7LDQfOAjKAhmi8RSO3Sf6GW0vDdvYvbvSQY876ZNsvLH0i3jUn
	 CJ12haf8axvuxaW+aUxoHqvQ7Fb8+ZPLNzoyAj0Zc/uf+I/E9G2DE+kaJCZ60Byw+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
	b=yXV/2sQpFp7Y8ty+kkg0KVwjZuvqJmog0YaPOTL43DHWlzgtPgLSkjDTO089n//onFOW
	 Y/DCy/KBuiuDS+EVCp5NTFLegsNMj27UDJ6YIFD5q8Lf0L52fCdI565KCR/IJDQ6LVwDz
	 wGrk5LNqx/RrG4VDerBeRIMFzwifvH/2IdPW+Ks9EiS4nR9yzKh11aPSYsQifjC+VC5tu
	 i6lomb338sReibDHSovrBgDmH915IEZuFRVIvNuK5HgiZhIJOV2xc2KmytRR2sioViI0r
	 7hrYrxcO1NQcTnTRniztlPILJsxwSGFvipB7dTuN2XPi92d9M5akz8JgPwtnmbNOOsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGhfPA1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz89XgBl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A92D606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A92D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGhfPA1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz89XgBl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAFl074114
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=; b=YGhfPA1uEJIEBDfv
	kzGe8HnnRAgOxZvEJWqO3xTyCihEoAsH6c30P0LrMwD201gqhO+JfUR74vcSz7eu
	Pn/q6gorkmnI4ZikAe5xf49WSiuUSHxkEtq+jPTbu1OJJ8NXoGhYq96gH0y//rY+
	i/x+7XVvZ1OsP48gYFbXk3UxIbKJB6bhQp14ZasoGRHZtI/cIEbIE4hWMVyBzauz
	6T/BEgymznWVr8S4IsSnmQuWRjgafCJYa6+CUHeCGy2qO7awxWHMTIkrNuwvu4Cu
	Y2UrlBrUcgTF1JROsATj1ZlR90icYHSYKTFCPihkti2se6mdOCB3zt91JMpXeHW5
	vj2IZA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90x8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:37:13 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so2970911cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985433; x=1797590233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
        b=Qz89XgBlAFmWXGF76ySDOjm+KzBEkID+xXiTVjWIdUWRK8H7w5tNQhJiAWtA2c22bD
         nt/TQIpSedg9xo8Z/EyhwqTcjFTqL/hLAK6VgZbPTS2QVRbY6ELmF7dhzTltMHx4q6xh
         kGloeUjywUEZool6pRlfZ3bGQPgtkhZH4oyQj1vZNcoI1OKf7JYF3JQN/6iIb3RLkIaN
         fvcIhccEjDdOjf919FJNhhuJB/uzQmzCN4sn5GIHDPXyw9PqUJYeH2gjeuDPzdQOrio5
         AuaGhFBuh9Mkr9KjQ+yoWy/3mhhoJwdCPdhUWQSYo+hmEFNjCCQBwOCd1/cwRZ6F/hO6
         UNfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985433; x=1797590233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
        b=erGHuKZrFvGXZs9RZoFSiTD70dE/ZBq9+/locDoYXHXXkrScfGYfCurydbE35ERF6J
         BKsAz68xzjlssRIMMcwRL9paivlkKrtyb4JOuhAD2zFCE1mIGDpDUZFC7Am2UJLYq6s1
         huKl4uryWpNT8TD+e5X0BKNSTWs4aWbQVpnrvt6rub+tuyjJhaobaGJdOR2qsf/uIOyY
         KsLQWlppx5cHMNsujhwNxFHbwGkMQcIZEdVChAz3z5aEnKQrfadb6e1fLbuKq9DWfSyS
         w5vIEWONsGoza2kaNnLo+4hKKiJG2E0ZnmGJopHpyqTlLkqMbm3xXDh5xKLZtlHG33g+
         GkSw==
X-Forwarded-Encrypted: i=1; AL+hErE826EwXnKKV23EkppozOoXG/EZHqRvf9DXwjK5frWqTjNGfZcuoJcAXepmhDkgmdeyJADa4OF0erKTlK1j@vger.kernel.org
X-Gm-Message-State: APuU4Z90a55Yt1L+URSJwkZrS74Y85Um3Pac+dybl4DQnwyo8GrjNgtt
	wvYU5bXvCaRmUWMgVJQFmUgl7Fa+TjXquZT5i8Setdf8kjSzMCX1QADqTNM9qqjAqvaqUygyA/8
	vgBFFn3szgL9d5dW4at08VvkPgabjqRVDkb4GGyqfe1KbX0KDYz/zVI0LxAYaHRO6ejUy
X-Gm-Gg: AZFdTZdzBXmztwNZmmWksvV1/rUj4iVNZxR2J/4pfe5P4ue/fhThre2g4kp6XnL0uC2
	IHmzBoOAU3H71XfQVWvDe2aaQxjYi1wcO9LUDOww3P5FHrtRdtyIWXabiSUCizIG0c1q+is8REo
	2rpoIZ8oj7NrFEm6jEJIpIf+43GDSvxAM1nJLrG+qeLov75JAwawW1pVL/p8u6kaYPzTHHduEAC
	zm0yku6Vxp7DOMmU2JAGfkq4ljlxuQyAWbaXGxbRc/6Z93pYmqOwOhzs6TmnOibXek780MhdbYU
	WfmXz94CZCr+jL2T1fMVXLVZVDNkewLjUbX/8RqRYxjLLAnBpQ5xhLyvTqX6Ez8JFXefdJDx41t
	BuuWqPM/sSkkGtzGysETCQcB1STklpspaoH3n+WN0nwOoOP+o/k44BE0b/QA6qAjpda/kHRI=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr84533385a.4.1796985432725;
        Fri, 11 Dec 2026 02:37:12 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr84530085a.4.1796985432302;
        Fri, 11 Dec 2026 02:37:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5ed2sm545135a12.3.2026.12.11.02.37.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:37:10 -0800 (PST)
Message-ID: <6e139a77-e003-4c69-a892-81af7700e513@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:37:07 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8650-valve-deckard: enable iris
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
 <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX0laxIQVImw+5
 MZGoCSewgih4yfFm0gsgIT68itTOF2PdYMZA7agrlJFhugSLIcuue94KoEMgwKe0cI3v8EEjO0b
 2dP/9z1uFY6UP3CHsGqUOPmoIIOEAtQ=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd259 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EIjyho8iyb3hdBnsbI0A:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: kwd2SFAGo-w5CJkZk0au1vMmh5UIx5kD
X-Proofpoint-ORIG-GUID: kwd2SFAGo-w5CJkZk0au1vMmh5UIx5kD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX2Dmx8n58z3mH
 wVdwQp7ovpNdTGJpzoVVifTjDXWScMeh2Bn1WLu3qxUWvWxkIQu1hzzg1fgb/160Zr/5Y+iwcIh
 UK3Uxj6AEzYbDclV17JivTnuWembqxGzDoXtgmggDZbd5ToEPa+/RAg9GzSZIOJGzRYIX0Fq1kY
 2C5zAobP79AzMzYuF0Reisj487D/17s1BO73Bh997+khLNW0YICA3ydTRBkTCsZ46+hDUT5xBH0
 9A/BS5AbedB6iYT3/80cq5QhCNoSi4HSKLEIuSVLR3cjIOAPxYhkbCb2wQ9uxxWZBtPpa6jG+N7
 07MA1XeQJyKOukYNpXfFycZ7J2VHFf8FyWHfwcZG8xG8KUjc5eLGRWmMgeem0952v6NqdVQ62GV
 3pBguIazQJ58frUY6sBfX9HDakGlyokTpGCw/ceTZar5jJyvmcY6wH7x7ZhvOnlyja3zLRcqQkC
 8wBIk+HKitxBVsWZzXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/2/26 10:52 AM, Neil Armstrong wrote:
> Enable iris with the video firmware iommu to allow starting the
> firmware from EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
