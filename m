Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004772;
	b=CYmXsm+rrk6Yuqmel2uijMZbxO1+DvxplH3ixuEMMCX2/OhpY4N8fcUTZFYH4Wvj/wFz
	 PLdx26TYsoqZUQOB6aDmpcC1/uTZLBjaIsyoVbBTT+DwKrDgtP3hPNReqPIPYKIjeM01I
	 e74RirPTvJv06vAWMydEpBLAxNV8TAYv/Lp/moA8k4Pz7h/qRW4bNNa2WqPON5QTMmJFw
	 H7Lk6+ApaP7mNrW5aZqqbT2SU8cLy42uz9c/MloQMVZLb5qdJZn1IMZt8Jblp3ArXGIPt
	 068QyiU/buCNawgHKTRE+2DzxuqbBl06P8nTUhFuO2gkb9dRCZfbEM+6X5p3RIsnq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
	b=PSuUJGnnlMEmP1n2GaMG+w7f3njNz0hnIBYB7oQyH7evIrYBYtCTYloQsj/up0xMkznn
	 uFE4DhK24Gl6uoXac4OuwAx2DUVJxwK9jMGLbK0THOGUQo0wBVl/3W7p483BeJtqQVxLn
	 oj0PLqrqrc4XaHEEZecbzBWF44L7oIxuQmu8eRo7rqyY8rekQaMKvTYAkZwKXmHwQDsPA
	 a/Xvd3o+X1IHSFIQzZ6BjqPDPrVYJZNWdKT0almGPb0e6X2b69mYSE1PjZ9zgAmc2xUBv
	 36OUzZQ7mvwNiG9JefFH6X1aw8cXR+bXvwIChTrSfDCzmZmMgH9sLQppPkH0RRl9J0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfP11pTl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59815606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59815606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfP11pTl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwIgS1724521
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=; b=Pcoty+Zb5SFVx8cS
	NeuEQbACKX3YvF+dY9ahRQcvFReb3Sw068k5jtdnP10VrQnzTnfxB3xi5oBE1247
	D3nrLdoqKJzr0ovGgZODvWQxnC1ecGgXu5djP/N3OGJUwJ9Oymkq1hF1jDo311ev
	R+affVveZ0DvR5vY3vPbya78KIZVR4CLhSDGo610CNgybgFAKfyS6bGWvrIo1hEh
	77xqOGIJBbCiZtsWa/ytcTO60gdgo1Ow4dS2IjfeSCQbZ3rTdjU8NyLm4JsGrQ1R
	z9ZyXohYSSpLf2vcFumVXWWNz3ZKqRSnmGyR8Gpy45f9CJov0mC8AHT10hYiGr85
	ENUdHw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb72k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:59:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so3990111cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004770; x=1797609570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=AfP11pTlSzvOjnRuqEWZyyv98BVgY308f6IdMcRNammZ0/F26on2riSHdcgF6Jo2bL
         0DPPgDIPfZrHf5SSOzgPWa3+g0bRw94SPAYDFc+WgsygEfbk/F1+yisM9bvqVxkd1heG
         C0+J+N3VUbF1zgtStQGGd8TXbLWXpDKFz0cJeoOlNGI1rsgu0HvX5tfDq6btrfSDXqjY
         HVg5ziyjDzJtjuDP5/dTDeAJlmLsXWwvZB2ZhvpCbOdAlkcHj9VhbhG9HLsR/DgfazLn
         vwNhbFZLv9BaMp0iv46ZHHK60XcmPHys1vfoOcsKzcsA7/nJUG6N0hqZwwh6XOSL7yGZ
         5KmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004770; x=1797609570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=gkwQF1tRDlGMRV2jCUB/poSPLF4ydS2UPH+70zIyHJRAp08wzVJUJp6E4OpYizMsbq
         APeskib7iqc9s+Z9lo7zqxcVdYC8KeGLqXyJxyFEY2GZvu9APERMTManyEqb7+E9hWos
         onhGN66FQV4klpuB6TkJC1e2QiOaPYUS7Q71/cr6LPSIwsd5To6TOOUozhrTyNr7mJto
         n9qXjJnicp/+tUSB63ElRKU0zcx1779obwAucC0lvKrSvjK5Rs1xK/g5IhCcqw1KCDc+
         +uCZQ05PQr5r4f5L/I7XrGr/CJdHh2y/Nclsx7vqR4FYXv+EdkpA4yrDUOuG6fwon2MT
         qCTQ==
X-Forwarded-Encrypted: i=1; AL+hErEQT33bDml/j+gwX7s43ugNktVky+abTfWTKGvpXAb/VVIyjsj9pxJEyA94KOPn9IbcaqDoToDIP7fFpRS1@vger.kernel.org
X-Gm-Message-State: APuU4Z8HrBy994E2+egQal3tzYSlACNKsDbnDgZjMiHabdo9PeNhnrkN
	YU2TtQ8KX+hSC41haviR9+Cofaow92U2iE+6kBgnHoo090zKCXdfApA1cGaSXvnzFsPERVvUJnk
	L7cvupNqyuwHqbCrekZs7kGaDkKpA2qxXCujFZQe1hKIWJEUgmOIo6MHjtsMLUpm3h+RslW0i6u
	bs
X-Gm-Gg: AZFdTZeijet83LHR7JfU+L03siz7f+wfc5eXfcJIVBsHcVMJ4SozP7jj6H9O13ZOnwz
	fsUKlaY1UxOxFA2RpJ0mdLG5pvpyuIncmXTN8EptYiHwHPQjZw6QMrOqHfNBQzgTAocdxlZDDp8
	xm+PSkZpXtDIKqkNb/KuAMvfo95tetbivqZ7pjUFW3rcv5m/ylrCxNKeK61FuYBtkNxKLM1250s
	1vXZWKd/P76CbW0yhqA8J/GEpcIpVFCsN1XhwUu0rs3Z9Kur6G4y0DTVJ9WOkY5XJFgdH77V/49
	0strI453wmK+UtpREPe9EyNJOCigfy78AkmEZGyjb1YkFj1zzWKZL1Z95+SpVdrBXRB9hlsYTpk
	r7H/KSHv2h/tCQUCuKM3cUTxSVEB2i/5lHW1ceh3ADY7cihH+0O0/FnfpDRxK6JstaNMzEhY=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27706201cf.0.1797004769516;
        Fri, 11 Dec 2026 07:59:29 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27701631cf.0.1797004763856;
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm94800166b.23.2026.12.11.07.59.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Message-ID: <f95c566f-b0cd-4368-a472-c0eadc456679@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:59:20 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm6125: Add cpufreq-hw node
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX7iPym30bsWRj
 PiMvwoQXZ7MxOwa8aDyYwpUVaN3dJAFB/9Xh9qr2iclMrioJSpBu8mWkcEVBv2Sins7O7MOflgT
 sh+/qiWvuRCj0qpD8cD2gvEB8SlHZsI=
X-Proofpoint-GUID: 4LraCdrximVUndw6UZVBk7komY25Pcy9
X-Proofpoint-ORIG-GUID: 4LraCdrximVUndw6UZVBk7komY25Pcy9
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c1de2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ophQJqPJKwR5cvLhMcwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX9lPyOm0msVIh
 rAxeIe9dkldwGglM3PJvxkK0RaTBbPwqIgQwy0SYRlBY1YWbLVxKBbC00mew3i/UPxQYQ36FMI/
 PtR/ZoBkF4rCLlbgtGQShDG+pQMlx6xMeEHhMc6OKkrWUrWVtWHsUJ+Q82YrvB+9PhOFeG1BEqi
 fBWA/PHs+o8WjS1QLznmDO+ig0NxLW2c92BfedMImGDXzqGHlr+5HjUtKIwrgX2RBpjOVSkCeL8
 PK8HdfRHsy86oNmWjej0HQRudl3tNSWf7wy+ZyFyhAZpuUDrt2YUMsy4E8wbgmD7Ia36mTWdhMv
 N3JWJycJjYJC8enhWCDdhAABgHUHuBi7gk3IF+CeJDdTPYlQdmCmlQpL398XRA9MLNhA8VCAtGD
 fdHnmZ5sEn5SLcSU9FCTbA674nHtFwfkrKQpJmzy1Jt5EU19gcZVC3yM7nXanAlMgjbeNZZUeFx
 Rn3/A2mbmWUBF+yiS5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> SM6125 has cpufreq-hw (OSM) blocks at 0xf521000 (silver cluster) and
> 0xf523000 (gold cluster), each 0x1400 long, per the downstream
> "trinket" device tree. Describe them and hook up the CPUs so the
> frequency can scale instead of staying at the bootloader setting.
> 
> GCC on SM6125 has no plain GPLL0 output; GPLL0_OUT_EARLY is the PLL
> itself and is used as the alternate source.
> 
> Tested on a Xiaomi Mi A3: policy0 300 MHz - 1.80 GHz, policy4
> 300 MHz - 2.02 GHz, scaling with schedutil; a single gold core holds
> 1998 MHz under 7-Zip.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
