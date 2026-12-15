Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328052;
	b=wds6T6kRbVkPWMlK68zX6I7TyzV4YMmKYQHXl3C4vPz36NnJskOV0nmzKHTyuXktvlJS
	 aiwJZDIhw4ty0qjeRzRixD0dEc0aVJ64vDOrJTINCQ8SqFF+cBibemWOybb5agyJBXaGl
	 N7bMduZ2s9P1PGqasJy4mRNxsIYB1kayhH2ve21ZztDtcIFdd97VxN4B8mS7XYRc5ywaB
	 779BowNfLT7S0tbdB6YRwq4+ptfLk/a0t24EhVbXGWGoBwnmorvnw0VFCbETmb+QKtaA6
	 XqlkgvAOYgvTFSUoDwFAoU8fOkLIUGvlBX8Zb8pBK45DGGrPFcWdqaVznfduhZ6r6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=;
	b=m54DMj2rkhRa6r2inEJPw3tQwg7PU/t+4y8SKbq/U6i2fOJS8wfTIfwBPHk45ejuNn/O
	 LKjHF43qhJDDmBoo7H4nhZ741v/4VqN0LQHkIET9lPBarRz+d2/uk4JxXe9Azl7/PhJ9c
	 tUa6rgxk/BhDx+sSItpESklKYYTQ8sS3x6FLV+iindfBC0vrGZlGsY+gf0H+L5nbyGzzo
	 398rG5/s8BpmRTgcpMxnNXawSZm/tB1Aie7o5Gp8me2GfidQREoQh3KjBJKuyrb2H1gCG
	 VeHzwIUEnFNTy//fmVTKfIzwcYgXB3UeT5+o+Nz5oK5dmQDH3Bu5v6u10WYcCQcUEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuR6yt3J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArSq5PDm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BC9606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuR6yt3J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArSq5PDm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tuVk1465419
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:47:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=; b=PuR6yt3JrwImCT9M
	ri/JxS0Gpl0ZoCLNs/TbSlYTOxCCwKETkLZOdR41s1N+Zd5c2iDVp0SKVF6UiJf9
	hTcP0/tTgbzWQx9PBJq1HSj03nlgCZVLjyYuWznKP6zUtNf+XL3M29AzO2fhYDk7
	6CDwOJN9KqbhEs0NUAOYquCZb3M9bdFqBucBoG8GnZn7mvbRTW1jhbQsXNKkFgpG
	G1M4uCfcnQUC4GJWbK2FXo9iBqAJsbybduyGnCx2JOHRDmG+S9MMl70rNpymv/qE
	Pz/8xybH5D5wYXlW6OLMpK7ofZdYW/O9NfyCMMtP4g7X5tvd/AHpN1QTwKsLeLdy
	C1CZLQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4153j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:47:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso1324401cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328050; x=1797932850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=;
        b=ArSq5PDmy3fMt2Q6KKRoCbi6dvE2uR+QYHas77AdI39Mk0ptlre4R4IhIgGFR9RtJ4
         FW3p0OLyrcAT4OnhDYLhpNIPgoGAy5nDbJibDnU/9aRNr6wVLLMYph3Tm5UqfhLy+nnz
         05IViUeKYUf/wm7P17rHu3Xghkt9V4/u4jN9udjyw8PFsgibdZg9j/PDbrEzDKERJwNu
         v4KPjUDRMiDHP+ncCiK3I6BLV7Opfy9atAE/0H03yRrOWio48lfLBcFQDiqq3hBy3Kpx
         27iOus0NH99BhWGmDls042biY2RlvremPa7tMgETjdTtMvD9+DVxQSH/5HeJt2aZN1z/
         J5PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328050; x=1797932850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=;
        b=Fwu3bORW1QfueNaQ/UBvlZOjCDBHjNSDslbTXHRcLw23mBAjv3PGGu107u3pJS52O9
         0WVyP6VrgDI1HXn8SYgZAfzvVSqlyhfIsnMkIekNE5PB29oCpQF8GlgAEH13YVJG0O7A
         fNkAIpUk3Z5liE4ilbYAO1FgupA3B3Cgb/rUfYDu23fbxA7TX1Lio+9WBbS4QLFSLBuR
         aHSnlCReXn5qjoKy0mnMSASzmwB+qf2a6kL2S1IVK5hsnxhU/ukJv6zOO3zPivO0WDK4
         MvICas4xi0ikUEf7O/0h5HPDBmV9IlN+G8Gn2ev2xSu8bohENMCpGzenWk1EnpDCq4Kg
         eSvw==
X-Forwarded-Encrypted: i=1; AL+hErFZ9oXMrjdCqNBm1DuLtn1+/A/wbyTIDZIVqRLQZFKAZ/a/U8hNvkajarqDECRgiFV4Hfix9kox60wo1C1/@vger.kernel.org
X-Gm-Message-State: APuU4Z/HLaUdXo3VUKGPZR6m4wPHFEM6TFTnjVsVs3ZClkrRdXD8j/3+
	IpdOghERKLV2lqie2D7CKPZucbDIIYC0rIWo0CXkD/K38pjsPHgl/i6aGuD+uzuKFpn+Wq84aaO
	e2hSnxyVW7/wGxYqbtNQZBisOEbDufVJC6qj0CBuNvOoLyYI7aZ1/3AHiNMlfhrXCus6Q
X-Gm-Gg: AZFdTZeD+q/znZVDcJjasQkAKcjxB05MrfTcelWNhDY9sGD7y38GjQCAnr51+N8rjm/
	8lgSw8K+1B5zJ27d81tJnG6K0iZCAXpvF2PCXD1XCKvRLVJYjfIeYSnnNdQhAYxZmuIl+GCvzvi
	gI1h/v1VWWH4OIG9CioEHd/zSI5lUniiWqFov8cKRAZHYs7HcusxBH4HxRn0lWYa0Q82gROvVTw
	V4SLL7nr2CqU2OGebxmUCxK1eT83T9mnjw+JPN5hJE/3FmiMBL9IJZMKeO+WH1kz20RGp4bpBu4
	j0N873SlHVoy15Vuz1FpufTxNz+UrTc/mDy7FFYS+JJCt+qRNOQuCYHTHCDrWNFK9MaJdA2Rg3U
	Utfw7Cz/81jnjGf2JPnDOxT/pmwai3qyxJXo+u9r5bKzQvecuIZtGLUZXTuuugJgVzVMtJKY=
X-Received: by 2002:ac8:7455:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-56030270043mr27550741cf.3.1797328049630;
        Tue, 15 Dec 2026 01:47:29 -0800 (PST)
X-Received: by 2002:ac8:7455:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-56030270043mr27550551cf.3.1797328049147;
        Tue, 15 Dec 2026 01:47:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm37600566b.69.2026.12.15.01.47.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:47:28 -0800 (PST)
Message-ID: <1af88e6b-61a8-4b23-9142-bd3f5dcbd7b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:47:26 +0100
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
Subject: Re: [PATCH v3] mailbox: Don't log an error for a missing mboxes entry
To: arapaille@atlr-engineering.com, Jassi Brar <jassisinghbrar@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>,
        Peng Fan <peng.fan@nxp.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210cb2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Knk3v0qlAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Vg7sUNg_9i_C9elkFLoA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: Yvtg8dhTWgHLwrukg9KCRm6-Od0t8YsC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+VOkG5NQV31/
 fjz0bS4GTeji7/YnDqn6+WCy0Cr5zMffxO00TFXgDIiRks5w6vU6M396tPfwJSb4cmTNtplJBBi
 AD+2GvZcSMcgoM+zfUtP3ahZbmPYBIwaYs8sJHuLxkpyIaSpVZi1hkmNcPdO08OhNLLZeEQiaY/
 JGMUAS3tOZKcFMmkkHbo9nL/tqq0BW9cwVoDhBEl84teG8KShS24vJKoFFjIz0xR/SKfXsQjw71
 LxornloUFEpx25P30XgXwLtKi60DlyosUnouvsmN+AAvNhfEW3KDkABayGuPR72FL+HkuZps9hQ
 jXYnHXOAl+MtlwxnTAJubIgVDtxMgleJlG1B3DydIBAQ3pQ7NCF2iUBsXRuPlih0S4Rr3pQ7QuR
 uHNPMcyy/fju2SASMnLuYvPEAMJu8tmVhpE0IpB0nxgVoLKHLHsgaXgbofJZW8tJJc3DWmkQFWU
 mb/aHHM9fpr9mgS2eyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX5TgxfCx9cCpd
 L8vQF14hgipF480VsUbfO8Sk/TrmZUc76WAawWYxnkuM6VqM28gUBQf7gsfUDp53vjXnytR8LMk
 9+fyr3EPCPV0h3qmxHfmim1S7Iin+60=
X-Proofpoint-GUID: Yvtg8dhTWgHLwrukg9KCRm6-Od0t8YsC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/14/26 9:18 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> Since commit 8da4988b6e64 ("mailbox: Use dev_err when there is error"),
> a missing 'mboxes' entry is logged as an error, although qcom_smsm,
> qcom_smp2p, qcom_smd and mtk_crtc expect it and fall back. On msm8974
> every boot prints, twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Log -ENOENT at debug level again. Other parse errors stay errors.
> 
> Fixes: 8da4988b6e64 ("mailbox: Use dev_err when there is error")
> Suggested-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
