Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590257;
	b=qkHI+hu7g31XQNrXDe/jZeHNhp8IWCLAXAKH7RANjyyfleJY9aX5ZVSeg5g6K/uHS+rl
	 96JO1UfBfoquxSrPlzQuxxD7af9XSZbb1fgs4y3k6adV05tiUZHqAfd6rPrDoRjTm2C5a
	 Rl2jWfYFL7LZUnpu3eDNghv2bwQAt3ep6ac/dg+UwlCjZG1RyKePOgivm4nNYpPfoAydr
	 7IWkfVBVouxol2FjZ/l+nZkQHW/jsfzMNInNeGiKyLguGXFRrVaej6nSGSc/gKf+HxDJU
	 cB3sFvE5aR/vGPfse6BSrhAwNDFf3BwUPjTIfhbq+EtccRFGPk1RPN4eyqqSGxJFsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
	b=VSPR0ci70FFBzOC6I0TPQ7Y6988E/x4k2W7308re67qNHvre/qKuuPAkkqdWtQ/OpInu
	 JHg7cMCysBqgx9yhIDSP5vZjskYdtuVMRdCpbSDuRS7kJAyjL2U3IckGEIzR/fzR+1eSm
	 w7QW5dNYziS8lF0v4uYyat+3HFSR4jPezE2cz8CaDEJ1d+RRLkxVSL5DqH6Kn7dWGyLA4
	 Hd8XprIZdfKeHc7G7Sk+xOn2uf6rFVND2/zpRwUmycHujFNKQgvSxHviqpKTbUze9Zr6k
	 k3nkbafeEXYPGsQsHUf9xD77s1aJjcNW1a30nrUsxKpUvzZ8UrLVxaqeZ9SnGJk77Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A32606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QS052018270
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:37:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=; b=SU2pMz7qEZoMMWEZ
	bOtba31LuEERgSlAfQliq8HnwAcGyRtOYXzo8cGcIxdIxaU0to6k3GBnIJimVxd0
	jBb/JtwC52cflP5/EeXBTOnBXWzMXlSWv1XbNQWSufOHilErLWvDdsGl3omMcCYI
	3/n585vGm1zoeOcm8bSoKracvQzD/GJPJk8KIA0qPUuga7KMKtbp65Ren0+mxyfd
	J+u6qq4iC5d9c98FuadNL2ZyCHLhsy8kLQgG1HvzDTSD8eAi+7oHQRsi/otC6HLA
	5QsqA6hWYRCJdr9V5jr17l9lgdRK4iOequyYrMo0Ov3YbgIjg+7dmYN4tEEW9GBF
	rpKPew==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab884-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:37:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fb7740639so22836385a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590256; x=1798195056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=Vl0wUvjHfINEORCJMiOPpus6G2K61yNnAtaaNSx8ocvYTHMIty6gEr7PcM/RU10LFX
         EQLHHL1/RyGRNQay4g+X4skSWjUaF71fAK1u0O6JUkqTjuZ29sBlsPKBbd6Ra/gD2XfP
         BC3ghb0mcY4NPa6sbO+6+n8L57GFdDTDwIaLSpPrU5vxjvY/yLJgUnR9zcpPgyJ9tDiZ
         lgtCFriT29TTWcnMAtM8mONfN612uXQy9Qai5bl7dYqXcDquoiNAlHZA+vJdOYOTcwHr
         HybP6q+i07xFNSG6o944o9LU4EUZo8sGLw2jKW0++pAuVFk5X46GYKxDKILwk8sTjjdV
         FkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590256; x=1798195056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=AXfmGzyfjsuV6o88/fQdx38aWa5QMigQt4QlbprDxFWZVtUXstWhw9+wrym53WQOUo
         hVHAhMVBakCKpSBVXynBCFard/HUqNMcdgnEvXAO5ZJpCRhGpKkqw4ktouYvYNimypNz
         X0fD6Q5jtsi3iBGU0Kfr3tuCE9Yx3Rx8WT7yF6e1wwvUfwVyug9B/jGwpOE2XgsKFDMi
         Dy0Z8D9mn/kNn8PiDta5mtz7//xxV6qqOH0+9aRVi7a/oV52eBdTP+t5+wLBhc0rDmfy
         1NviseiyD/s6iFObopt26dTniRfno5lKKgeS3Y3GBtdPzQ7iWt4RBVsG+LdNnbR/cwpe
         Zbew==
X-Forwarded-Encrypted: i=1; AL+hErEi41W2SHzTnSbOf3Fe6TTazDcWJYpQMwHeqGAVWIgDuogp96oS+CJrqBHPs8t1J6wGLRpcoeC8EpyyNWAw@vger.kernel.org
X-Gm-Message-State: AB4q+uHeizUUsYr/b2oWXheXsQhPN+bIIu+oVYj23kalCIwgbza4Tuy9
	dhDwVGCPtrfiy5VjCemKDo3gFWXeKbmUxeEgcKu71Y8rBQfzbA4k2NPNxkZEHGks48jybrAc9Op
	PXwjstYAK4Fy1jKCKGHgYReTnUjmi+AH9cHJbZYF3GRr/yB0qdgCvmSlxE/g9yirH9yot
X-Gm-Gg: AZFdTZda1V3dJoDhLS33rY0/rlg6l+DeHCd9a5U5qu6PhSKA0bPARK/tGw055w3PxbY
	GHmbOH3oWB6PqeRyRpLIqq97FFy33wLTfSugdp8PKEY0arZ1ONEE9RGi78QEcQSkKVVVhjunlYa
	9Hr1Y+17i4UKgP6VwvrW5PgAR6t7FnIfRAX6ERA30qDIokMwH9UV64ba8PdDO3tt4PAd+IB0zQ+
	Ru0sdl0saJ0Y+c12sUd6kyawVhyOZbSQ/zwd/PHmK6TwJLpwQt4u5QSsG1Pt1oF3/+SZFDKDnKj
	iIfKJddr4deoaiv4zCVNDPk6uIMWXUnVbnW5vtvKsVg7YreySvIGdTPToyzqT435pPgNaUINNKL
	1aUWWRZDzOOm/Zu7CdJMFKQZ6uGwKi+IT221Go+GyV/Jx5xh9qMPIrILya1KMozQ/l7zRQI2uxx
	ito50now==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110667985a.4.1797590255744;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110664285a.4.1797590255259;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm1553922a12.28.2026.12.18.02.37.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:37:34 -0800 (PST)
Message-ID: <b12e6efb-2e47-4e7a-8449-5042e2f7d462@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:37:31 +0100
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
Subject: Re: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250cf0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6_NylIQNqh7gXqHMozwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX5UiWkEESfHby
 ZIwfpgVJAd9QEwAVDjuzyjPcxoCURpv7ps0royKTT+e57uHhD8vT5tQoF7cpDs6cNpNGX9iLg6h
 EZaT5V+MoirDeeSdORKRSy9FkzTMXJk=
X-Proofpoint-GUID: izwYKrG4dZDCbsZPNtGrnrnn3JtdvHQP
X-Proofpoint-ORIG-GUID: izwYKrG4dZDCbsZPNtGrnrnn3JtdvHQP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX5dg02vKwm6o5
 sKtdl9GkKtH45h9YRkZipRyKNLOC3Q6ySfer52AOIuP+iFg0iQbQFiatqn0J+71cLmLK6VFsoyU
 LiSg+Iqg2Jlr0ZZL3SdHXKOpscZ6wv0/cblG2zT+H2jw8wnP2htEwvbXN/leQgCtouWLCDqZx0R
 krLKmDb89XBmKS16XtPcpWP2tDvt9xArtyrs3S9ppRUQ70QrvP3KMiMSTbO1PyxS1f1WF2uGiBF
 fuh+/ik5eY20/4xsutXfxcRve/jH3nNPYw4IP3yXcIQvJTOzgTwJyQAtpfZ+GXJy6HBKjalXQDJ
 DYwouSe/wI1Wr6fjcg4JCwNMOJ6iELBC/3o1bjsSks5QrVnkXsHTCM2AFof6BlfHwNcJjKSOPST
 XuyO2EHZXSw4/gbOUoEaJL/D3FqFLNrAHFh8Tp+aTq+VtQFTkfWBiYsqnoBfsmGAoPDaghfZsrj
 flG0KP4GyWQjcZSOUMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> Drivers that register several PM domains have to call pm_genpd_remove() on
> each of them when probe fails, and again on unbind. Add a resource-managed
> variant of pm_genpd_init() to take care of both.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5

Note: this tag has been deprecated for a while

> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
