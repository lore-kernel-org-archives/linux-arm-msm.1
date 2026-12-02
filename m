Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213738;
	b=eUz+m/j+6jCJw4rtRYOl8uv0Q3TWDtv+FuSuZfOiJImo2QnX5u0AZIqhJfg76trLPvMS
	 UzMxXq2RcqZfgEwy0jPPtqsJYXLEexGzDz3UvWcSYH6QeLOq0JFfwRDngnHxhML6f1B9P
	 OlDRvmPFMb5DhmplCpLm5TQWPtXk89zkgp2LaagYXFRz5fkMRPwqG2eRuD65ZEYk+3hDs
	 8m05NgKLvMIKAtT+vtSjl1BheTzu/Orcl9rIzmA5R5SwUzg8mAK89DToDb0LcPNkSMJNH
	 Bxx39AnP90Yu3hUJt79Nuj2P4Ohdnm+BBnte7w/sMZUJn+zqwqLwi/oh6ZiQCKPlolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
	b=l3voB9fqZZgaeGulebiKysO4ckAn3ZIUBDXyEJzdL7MFa4RPWn9OhVa0ce/U68ZhtHYm
	 i2nszJT7V3ZvCvUQfF5JB6f5MvuHH6rxBjVfxfDeWrpe0n5/i8UnELVNcPw7BuKbZRyC2
	 cdS6F22rJCKAbNS1gFVCLA2UFXHtrI2NF+d4NBz+YDLzKEQBgIvM2bGCQY8PqeaTULLh4
	 10SSLLOCfffkZ1RX+3hqngXki9KDNX6ceddMm2UtBqC/CteqPx43S3v3Z5O0QYlCl582t
	 Uu+wYg1SSBLba0/6fflblATMPbcPWtiDIA2fNF9UNE0r5zgiQPBpUjDR4CVxUi4+/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD502606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD502606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ABEC33654111
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=; b=Us5G0nWzESAcMilc
	+LbH4zg2p/2T2xyBBBPZg6Sr18x8LvZ2N8MOKRaD6KSr58Nu4Deql2qZo9NGUWnc
	lfOzuDzPkecljmH+CFfz4uOcPDyKxmhd9LL5uIrxEGf4q3s8V1AVmAI4MSpIPPKy
	zbePtnE+s2FxoYI/5Hy5955G6WJ3foQawZhKxMjpYnYb3K96zRgrJs6wq9zASzCY
	qRtbYI8u+az7VZK9kAA7xTxAJMe9nQzDV+5xNcYct38EDnUVpOcUoA0K61W+nlmi
	ikR4EiC8cV2IRnwYyc9HrFNngQDiMWGvPXo7rSjJWba7JJfOzC50DTja00AQIq87
	rTA+Vw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0f43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949d87937d8so75628585a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213736; x=1796818536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=L15qFessEfomHV/a2L+H6FfpF3nue7FofOICLrOp+DitayAAlD/ps1q0fudBWwupPW
         LcUD/y17Kyqweb0Exi93DaziKObU3h6/+S+AGD7x7aX9UiVTACcXEqaVDvYv8bhnz4cq
         GBCqHyDMIKtFbTpkORUhdC+ZS0S9+KIOnsebAboKC0aGjgUBHbFILhOwx4D7pTxT+lT4
         srlwpvvUSUuFKPDvhj6cIKTqvXYR887RP207VaMxHvXaOtsg0V0KeqSC5Agx+K2+sWb7
         hdxZYjq6LHCxgd/j57ru8vS7Q+qpyXf6sw+aE/rg4ml72zRaZNOl8lX0QB4a7iHSHQak
         FxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213736; x=1796818536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=KszwCAUZgnH9399bSZbv2P1ruFx+lTH6PsYKFnldtSxsQsUNPnzJh6a7GPoOSxLkuH
         Eiiu5DVXMU1NddZB7OYktsI9sGruEdlcs07dgGTQzwp6OCW/NrKiCGIuwOMCCRF3RPSi
         oJORPsp1+L7Jnr9TTahadL5xMQwbTdE15UdGSW/ZhB1OXTgUz/mQ6FQCXvjmn5MSgL53
         PluBCq+mBWwlAF6z65MUtbqtzsJcbrzavtmFBpSh9FqHiAlfsszejsvqiWgWxY/bjj1P
         +la+dwIK5pFtUZieJTYN5RVyYzidqimeWlsrvBX/0vq3rbpS4Lc6MAK4Jbos/CLxHeFz
         1wXg==
X-Forwarded-Encrypted: i=1; AL+hErGbUv72+ID4AZZGKUrjViuPTQd8QbV5EBty/A+MdFbjeqsHZCVVBwUnBkIyB3vyIBzzHTboAAyHTw5ieAzV@vger.kernel.org
X-Gm-Message-State: APuU4Z+P3b/KVo/r+K0HPNhHeUUXF3LcEHF07ZkkOexfiOqalPd0Eatg
	Af4alRwXnuqfT4HiReFmtRa+Q4isBzTDOyvSZH3BlwQqdZd0gkqVmdyUL5emAOMOgnmlD66nS5k
	iC63HnbwmJ5OpyL1Cn4xjBqHDmZjdyWlrWU71Zx1UaT2E0tZZt4/i3VmPFCznXiZFu6XF
X-Gm-Gg: AZFdTZcr1b0ETsnohk6YecXHm0No0VsxHvh6A/NukR4UC0ae6IBPgmDB3WCveYjunz2
	F3PbPpkY6PRSTLd8WZJUgy+I1Zu6Gb8hvUnFmeBWsNOv9tLsi50wwgQQfl0WkDS54ziCkkKdBML
	Mwo4idcv+a7qyAho/fSXjB1ysowdQzlsWLutC7VthH06u9usamNUdaumq0YQ46ZR9wGKgC+SAZN
	uiLIRTxBT8H7ZPsYIVPLrVwJ8+pRzSMcOsSAwWv859O1eNk0ncqYcWlta60jpoKPq6EjyBjIJdY
	2Svtj8qGLREVJumDVsZxRqeIyttHHi4DL9ejlrg4iY22oMeWX7IiGCLnU4LxfPsAW8t9f+3bHJm
	tLFpsESkPTsFncX1YyGnDQ8P+s5mLOSOuMjAfSfFKeR87u5OriXu1k/9Pkjz3hZdYJPeogQ==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322640685a.4.1796213735921;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322632485a.4.1796213735416;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342496666b.23.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:34 -0800 (PST)
Message-ID: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:15:32 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Fd0jXNLfNPL6Mm0AG3wA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Ov7nGzclJqpCoAam0Wy-P3IkQ3wN93SW
X-Proofpoint-ORIG-GUID: Ov7nGzclJqpCoAam0Wy-P3IkQ3wN93SW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX25UJB336pthx
 UfP0/hdsOua7SfsSH/krKDEONb7cXgTzfricXNugk5QicNq4gXgWWYjJxk+b87Ae+6d/3oF2sbu
 NsJjTZ1E/+XwLmObfyQbtCm0tbmRfGU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX5OUFvY+ofZti
 hPuSmtGLmNzcOmrF9BZylDCjps+EOhjj/VmeQlMY7fJwrmvjEtCYErTWb2Ny04EIP87tXB7DCKE
 acoP7A+SqfWOUYE8dN3tCOc7iw3+lFtN+Gh0Qwduc8kimG+TdLvTtauKMFwAIrxYvPq4Q76kVtV
 dVfN5gJgXFgw2miQSnxOci80p9Nopo7vk/7O7o6a3M67sAUMGax6EGAkIdbLupE3Q3KidYqD2V2
 Cc0H+T6WSrs39LQnRwSjUNJRnMCwSNbksbei8XKX+1XFus5Kqgg8C4BRT3+vF8a+dDFQhOgarDY
 M8svxAFOl+lChtcxvlGSq/i+hTa6pKSpAQtNVs2NaFiMOibD+oqsox6jgvfDijPdOmL2yUUTgHV
 ZKNfmoeQzqdnR4Y4LAWpWIoKMUxzDq/lWhxy7/ptWMZOPzpmo4Q0sQ7HeEmlZpaKfia3wepKyTS
 RLChM11eU2PZJZxkktQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 11/23/26 8:51 PM, Taniya Das wrote:
> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
> Shikra. This lets GP_MND select the supported PDM source clock rates.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

[...]

> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c
> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>  	},
>  };
>  
> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
> +	.reg = 0x20028,
> +	.shift = 0,
> +	.width = 4,

My robot found out that on shikra, the register reference claims the
field is only 2 bits wide

Konrad
