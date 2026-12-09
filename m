Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803683;
	b=h3dor7fl6SPMmJ6wxn157ZQQZPPolQCxYX81lZJYB19wGyU0yUoiZRW7PWpuBaZ5uLyS
	 9ksUBos4KenHvt892VTYqLQRD0OI1skhmRwi5uVL25r/lC+G8Wv0dhAzH6Gj+WTum/qJY
	 ycGXO8WkX/AHgSCxxZY9wgI8Jezjg9HTuR2JXhVSRRZyVJVEi9FnnC5esXrkWao5hf177
	 XvqOkUnZYVbKtA4CIgFXDdzJ0zqT6uU5CHDDS3wLtAq8e6AdwIwObQqLXukAJR9sX7dvY
	 90+jbA4KpP6oSH5+4NVhvwrB+naIOwmRxfpI9/iSThyXxBWRIam/Um+HHYUWkejPcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
	b=qVXAUU1RgEsP+Jz7FylzKtNH5iGMIGb+IjEka47+itGEJus/OA0Ln/OVtFiyz3iuVNI5
	 nmpCGvuEHCR3SPHAr1Pojm/bNtd/1iqKxfFWGneDgzIh2KzKKHGiGl5CE/dczOabKaazt
	 uNwpZlsS1OZ1X0ewpe6c2WJe/O6RZ2J4nztQWUPB7bhnQTzVhBxmqhMGIki4JZLfIqzbp
	 kFYTRATsh4eUrBNMf/GXo3dnj1vzjsuMxQK63Kq9B+RCw0rR/q3+Xq7thPJ4PGhp9dxnQ
	 paqp3fN5UL3Q7Ab/id83sap0m3tiVWQMA8cui6qmeqkt8ge/LWZN9idlxs7CHUi4VsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB8B606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB8B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFPN1011761
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=; b=V3C+Q+MyhjvNSy+x
	UZn4xSdl5dhCpKQyMYaMjDehH5fNDmZiG1CZ544LcA6SW7zWHMvSjZYc5D738SP3
	dpyH5ntoPmTXZZk0AnK1IkgNQ2BusCLUN6lxVHbT+hjMGR/lJwbXVv7w0J6GwdBW
	DYl4OwvdxW6zyxABs9UTnRO4nFXajEyIoREUXEAwkHxEr8d/4YvrxrWwpSB6fkfQ
	PA6Llg6Z0vjePoIPR39UEJqNVK2M98ORIjH6KPuamOCYr87GEb/VdBz+sJBocfcu
	W9QV4VrGng0lv0QOD/NNnlS4EQcIRIvLNfxuz3fycY7jNedZoje67YNdLYUtddSw
	/F+MlA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresabpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:08:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so1356991cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803681; x=1797408481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=RtwfBTTu/wPTrzSS5EZS3G1WRBUa6eJiEscqhMuUP28bRJ8EqbsE0J0RbI5Q+TT/XW
         DQI+0rjWNeCoThFfuPdAGGE3Dt0On6Sxs3K9nQihLuqNKPV/TQJLTv6hK5EGe0cToTh3
         9NsQ6hUDp+n0x+HvFGdzSh+E4puWarmUo1soxaoVSmVmjMVN/B8uSkunJyquLDtVgr4x
         9dOLLObgpwW81xr6plO8NGYK3fUUSl/US3qRdHDxwAKwHCWsiUa++sa6FeyDYGmxKcVo
         DZKydcAWzd0BM52zq6e7GXFNZ7t6WihP+GybNR+axa5emtla2OEBt8QLMf629Sm6Chxf
         weFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803681; x=1797408481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=iCadTWpn1rqdsJWuaHvOa7beNMmT9bbO+CkjiXZckAUUWTQOseddTKUTql+8rHYzyT
         mkS2mWLpuea1qlcKn58YnuuTRlR+LoZBYMkrBt7Tzbi5m0liXDzPogqBJqDUictpWoDW
         7xdVb4VMWso9L6yxfiyhKrgcQRs6FgdIhXHoNoeWuOKhJYKH57+uuTPxk/j2bw7fITQQ
         Vzko+svUCIJER23PdX1vWv9O0SvrxrneApY5UIRn2KzNNGdYc85bxuksRGn1toqpNNGM
         g2WRhC0W/txeugXoUhOdU/57iB3FQgwrqtwrCLl4Xn27qX9xlcMbF45PFvLxrU35TcMj
         eVYQ==
X-Gm-Message-State: APuU4Z8JQjZUEwcQaw/ZJ8k0LHb/tZZ+ToMItwODi5rKuSSs2C3UFNp8
	KMWuPBqy0LGTWZOXY+W5igahYX6Xa16qJ1xdG532kmX1fVyvICSnTRv8AJUJvLKVqgoKYGSo2Ek
	ewsluEg9uaDuXEsBinR2AXMtylL6y0l3UVOdRhmxV2icTLnmRhelonaTBU+bNCBrL5M5m
X-Gm-Gg: AZFdTZezPQGemz+y8IrU0PQbdVdnX2piZCRRUUtb9PylRlf+p+04OIsJPg+nxPbKlGE
	ORBpKoCMVWxHFAf7fB4Jp0N4+JEFPsHLdGECu8l7qSeC3G32JuPxOGCFKQyNHRr2iGNGIRNOkNc
	f8sHe2tmJ5hMzdoclknBLI64gq71Qj6yi8BQTyrP1rDwCs0zKpNPzZXlxwooFsMZOju6GmnsUTt
	21ZDYre1+TODtQ8y3TBTujorGQBzTW8n35TQylGCjAcKGzW4qW0vTtz4lKbRzkf+ChTGrt5fka9
	NrIDScYvlvrtOX9vp/Anl0VuNCJQ1BRzCsvRuuZU3cntpgDYYgh+hFSm6KtZev9WqrLI2wvWe5c
	pXhPYG42KSffEaXwKdnRIaKD+QXfgbYHdG4F7AlImSwXwBWfzO1oAsFaB+6M4pQtouIpgKw==
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073591cf.4.1796803681347;
        Wed, 09 Dec 2026 00:08:01 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073071cf.4.1796803680673;
        Wed, 09 Dec 2026 00:08:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:59 -0800 (PST)
Message-ID: <575a9f20-c473-4c34-ade2-55869b61711c@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:57 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX0MD4pfEOixGq
 d5gAl746R7m5Q3GgfF1SBnylqOfFs9Oa+MSteyM35Ag6PmLqknkRgOlB9YAGXw/D/XBFxPXkcmT
 VgcgrjSzMlNaXi3vsLga+J0FalAi4GA=
X-Proofpoint-ORIG-GUID: jHdgNs4wyxtMBgvXlapisuHNIEkte-Nr
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b190c62 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX2lcD+c2j7KCf
 vO9a5ZmFWlyi0QZ6hUszO0mGX4ks+welJtU5vGxwbmpvr/Y1I+O8BuTnt7mN/TakC5ZWoilxGJa
 7jo6ZaJoHBY0dkN4sYvklrCq5QdOBPvABltyer9F6iPX9NMweZWpHWhquygD2ecQ2rioUUCyXIz
 WbOlq2YE7mFHgGzsbyCnnq3C8cIyQPMDjjbpAji6OeJzhSd0BwBC3fp7EfbIDUCzxHZGjSMNUom
 6GjaDp/LMGgez/zlMlZV2HM4YeUb3kfsie4kWXGge3EtvdJXmtl2IqqRt+D+OC0tLuDEmUcycoT
 0DZcXxUmbOS/AQvpuyaDpO/WT6k4MibFqTwu4N+K/lexEbqDMon5uEmNJipksTIGGr3W/1V02bS
 GLSOuLD3UvEir3IV3R8X9KwehX1AUPUyKD0rO1mDuYw/YQbnlq8yYCRyX0YBC/6dUzsAeW9/8zg
 d8299zWk9ucv0Jsj68g==
X-Proofpoint-GUID: jHdgNs4wyxtMBgvXlapisuHNIEkte-Nr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
