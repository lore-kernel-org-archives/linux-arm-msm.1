Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499719;
	b=OBPyITN5XvfEpWom1fU/jCMnhRDaH1K2ydpBfUJiqmPBAuO9TxVNpk6j7eBX1zcKinhF
	 tgU45PyGdV7N39pXdJl1u2W/9wtmpRmC7FJfxER+HT+BsCd46rCDQZOh1sx0JaHNjb6eG
	 FgjF5RaTvuLL817fSTU+eWo30gfUJYJCiPQ4gCFCjT4xAxYmMcCQFJseK6A/M5wS0W35J
	 CAI+Kyt9z86uDEcziSA42efbgAOCvhqWE1n0mDKjSvxvagZ0Xf/lbO01dEm50aUsKjsFn
	 X0fh2suJBRD89UCW0Jm7wu0EJzYU3SsoJY+T+snAph5b7B8nPfEV9czZ/S7HZCjrYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
	b=P/7U6YFnQcFSqrE4Lv1h+zalq4AnNmt+AXCMn34KbjwRGJFwPFS64v+l3cDCnfC/pg5D
	 Q22yEbk6qo1jSyOqQiywhjbzndfsaKN8e/ItFXs3lr7RtvI/UOrdesyGSRWbsgzFLiE4G
	 RTw4Q6vvTL3r3kpEOyRCkTqrTWOTjlKwF3SdQCF/qnOjH6Dsa6o+kOgODrqBGMay/qCVN
	 B8tXu4ZAmP5eZqyGgonG4qp3ruX5BsT4rboxyFrAd6pe1urxanlk6zH4ISvemtgqZFQY8
	 0lvTSpk0s3GdIdRyfVgqvJfNc4lG+/ajWjquQRmI8XU/MXWTFoGzinadED5DytzgDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYYN6Jau;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1C3606A337
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1C3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYYN6Jau
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4r61996324
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=; b=jvA9wZVIHzqA12lx
	nQDVqX7Vn7JnxS70mCTzf/pPbeubXx+6qK2DG0j7xW+VNAu80dAtG40R9e3zigbf
	fkmiAZTito8itmfjiIONUxgx/CxdqN2DA/JLW2WvzobbLyY4sY1eioIjwIsRCV4b
	OOAiZrkMWTG6wlE/y0pbsQLqkJ7Lf68mufRYtVqF2hwrg1Xu2Wm/MN+7DWK7oCF0
	ghskvHOWeD8SHjFhZxYgOM3698yvBpGXUMdgjuXszZtTSseOmqkcbDJNVs8USGX+
	BgjY2LuMNBVVH2793ovAgpGn0FYnD5S69VaekcnYFq7aJ+4qkY35MDUiOqmOrIKr
	IffcJA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbkhsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso1275141cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499717; x=1798104517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
        b=TYYN6JauJ2+Sb9H5XOHbvc+L0E6vSue/eN7sFs5oS/uOmniqXevi7mvtcYJ4Z92vA7
         +v/l114MWvorHYuKfVUGUhQFvI8wM+qG8IPOXwHG31C35DjHqY0ITft22lSlnBSI+mDs
         gScxDVsn7Qa9yGmvAT6okP83v6wt3FBkA9T6H9OiUHnP7qjC+FoDivdgS6XWYkuxjfDr
         TSJ5rdcQSXXerebYDJ5biEqL4gIfPl2+Y7BWdL2kT0HMkXXtuuT3B+uivHLW/7tdMy6L
         qjLNvxqqKnoGkGyo4jnsuZvm5YoycqY6hX59ckjxhKqpCH1+JYKvi9xiybsEtuteYOPf
         CESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499717; x=1798104517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
        b=Vlubm636E5LiiDy/WgYk+sYp8OxPcytGV4Lm2D7CuCLBVyoI5+uK1czVFG5FGTFyIO
         2ds7A1mUsp9AaU8sJSChug7mQjxc6J61zoC/LhvZTo2rewwbaUI90AcVJSXap6hNXrsk
         E2bjVutyVm66OBXWaIYO6Ska+LH508qXjh3AaCaZyN2NNjAyjfrpKp6VGZGrGBuVD+9M
         9VruO7rOwjJb1cJ97AZV+lm7Pd8rsEOWgF6op3aKwD+z5YN/faTrZngq01C1mbFCxsO1
         BibN1eoElUa7gYbUBMjzuI0UN1aratUIg3op6goizTMGOTtsNusQpTS8hNEg0Py5ANBV
         Ea7A==
X-Gm-Message-State: AB4q+uHYloXaC8RF3iACgmf7+WpeO9ocbhzlYuHZYr9Nk6e2zpgBk0nG
	QdSfEEDvRQlmkJd7OuvfZufIbsrKItMbwJWpa/tndr1lZxDL7Nern/0MGh427soGfE3INi+by4E
	WAPkRyUFRKwZM0f2F/P39s3kfmLMd6idEd3EMV2fApBUJfWLvIyXefD1dWHoHPxSi94Dq
X-Gm-Gg: AZFdTZd5NWats9bx/Mo6/E/cCX1noA0eQrR5VVwb9YbDKCguNuv8Md3O6rwTeqLWdNN
	JC3aqqQgghXJCxQe2u6STMoy0TjzseDqSXt0cPMiNNzYKIbOjpMAFPMQ0ygft2Py9RhtuJbUGB6
	1cu7diNAikPDn0iemOJpbM1g+sQss6Z/WS5o5HS5OvXUxIRUJ665ml3c+4Zbi/89Q7eKCOYBW8d
	fA+3IklDacCL+F8L01rOV+EUhSBc75XVzIRztUvfPWi7J/SNi+BSjvXGzrkpHBW4SqgdcHSw+HN
	2jZIphv+CPvsVJE1OMppa3puW+yS/zWalhNEIItP7yicjA5FlNOjj2lQh08aJqwYPNR6cykUSBp
	kM5g35oww1PDZ/9AMWr7XSi43NrTAhfXyMFX7t5Y5uoElbF3e+azhU1LTK/chBFA2LBdNYK9Wzx
	Qk9MNBeQ==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr19064651cf.3.1797499717580;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr19064341cf.3.1797499717098;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm1407693a12.23.2026.12.17.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <c8bab8b9-c20b-46c3-a388-0b678c2aa2af@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:33 +0100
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
Subject: Re: [PATCH v5 4/5] drm/msm/a6xx: Factor out the common BCM list
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pfP0lrdeDSt0HZxCnKpuenfhEl6PqmW-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/MBDdkyk/O1m
 +8KTBJb378nyDmgg71Y9Jhwc+wHa3H9TU/WDVAth4Qx1gMcMjr2K0DQpX/mRGNMf5Uo1HyuVlm/
 0tL29y+GQMQ2HX0E1+UR7Ik76QL4zOs=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=PGLkrGL7x6EnqILGgB4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: pfP0lrdeDSt0HZxCnKpuenfhEl6PqmW-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX5+u2WBZfB97J
 Bc4ZBbGklC+63iAFaiYHyA9rAK9AJOBMHYF0gKqXHB4xVb19wG28QzDWqMET9AoEVHrVksoKI6S
 Mp1cpjUnjAOwhsBBwkZw2sZQeh4TTG1eMDgohG7xLEOc8+PwGYr/oQ9uK/AvLfagSkERAv4ltva
 r4Cz11F6FmAOUpZUESOIQl00qzcGI2YGcwyYugpxTMseVE5br5gIlfkNJb5xJZ2LDoUjXaKeowv
 iIkxTP2i9SaZpolZ/QX/Qn8lmFIrL1Wy93w6DMjNj/a30j0awGOerGCmiYKNxWtscrttDT9A7aa
 6UB6OBO93AbqaY8djU39js1UXzWdOpSbHgCDUc5i2qCtrVM4uMBIbaXO8rHAJKjnJAf99yVwDBE
 k+5/EOUuT6mp57mh6cwip7Ny4II+7DTzoWjhspuYAcyfppXvi17SIrlQg8AB0n63sIxIoElmgIY
 otbU2vBlNu01veQxGmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> The A623 entry carries a list of the Bus Clock Managers it votes for
> (SH0, MC0 and ACV) which is the same for other A6xx GPUs. Move it to a
> shared array so that more entries can refer to it instead of repeating
> it.
> 
> No functional change.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
