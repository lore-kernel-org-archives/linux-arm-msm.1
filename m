Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032190;
	b=AUJl1KcSKJrAkle39tkV3MYKV2ibBoIsSrCzmlBuMkrm5XlbN52ngnVYHt1Jly80HQCN
	 Gjx6/qZvBBPS/PH4eJuxKePkimQfdZw0RX3RId4zKlQdjbFdbmUD6Ihr7hNYdChTsF5MB
	 l7XvtgasJeZez9LU6HNihHWPIdtjx3Ho4/O2V0dQLf+GhF93M7rr7P19L5YbqZRdkxs+/
	 iyjkhRWW3zxrsb2eh/jyy0qDAfcrw4hp92xzY2ukg6d0KxFxjC1TD6E+FqMGEtVLnpyFL
	 P/3Eq+6+XjXPdNmpT6UhXnLY2K+PBAgkLTsDGNe2YdN0vaiRGinIeg9gAIRl8Ax6YJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
	b=OGneitjDdS4+ddEIxgdGLHyPy7lTL+MaW0vlzyeqrzNwy25scYShuKVDOzxxHvs7viJI
	 fgUEZlXB1zd+CHsRfzpGl2+lLTh7eJGbNu0vbANGBCTngaHp7iOgfp2T7c9Ihsmbufbll
	 3qQmDD3cA7wi4rg6r2gNwUnlcbV7zLwJyYkJIM680lRQp7I8KQUyZ6nZjNq4xv7U3wuco
	 3NqqDiOk7ZEv53OpIwFcJCD1u/fcVAD03KYiJ73Un54ZRwYd65MCyxU6FC74pnvCqSsy9
	 UPJdWNBVHIc+TCMM2YVqZKu4A9iKscZaCdR4XdUuIlk71BmViNl8yObp4Nd7P4VsC5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoMfNbdL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4CB606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4CB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoMfNbdL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V92u367291
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=; b=nwo9AGYXq0vnOoqc
	7kGLlGJZ5gsjrGvszDolWncKd2D3JnO0dqeNoOTD/Wc0Z0iJcUAmc3480EgdCveD
	ACsiBwYlh8vcL0mj4cOCndP7XmccVEs7JPYCi0EiLxMVjK8oykaggYsLOxxox8Sg
	mN/jbZHa7mOvtL8pTPyg1jCMSpb754eURLI2U667+HebA/nQsWYQImVLyYFSeQpB
	8P+ybwuujP3dy8QJEhFMOezH+wDmIBHldL6EKB1U6kMQdaZ4ZBKztewUHdzsLvfc
	+ERPHt005AFTy3IpMHikCQfUUx5jaD8hKLRF5jQtX5yNsuPC0m6gRvYqBbGB6NTj
	xYGutQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sfr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28664361cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032188; x=1796636988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=QoMfNbdLQGxMtnIrAs+tMV4iIFhcTWE3nrJNbv8W5BVWeLkvGhl5K/qdqY0BclvGnq
         g/ZhW3vWKn5pexpjrz5838QxMQ6AKrbqOlCwesq0mbjbNakM1wqdFqMqVh+mwKlnEn99
         4WH2NnE67N69XPr1YS+y96Icwz9UcpRhVUKOiTy9F91RQSSWwEo9uQlRx+thVa/MtM0W
         UT/68gKObwIp6OXu3EsInWMPb0tMy4CdyeiHORXcfuSBuwddJtXlaIXK5YObhJLTbV0f
         YN6tK7seUmTrsMPYUzA5eAzY4a+fRvpsuoNVx9+UAvD89GLD31DErG4QfYg0GcdgH8Zs
         DRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032188; x=1796636988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=K8pFXdiVdzwqUXl8ogrVc4LxM9BWTxcW8Ho736XhdetgKkfaM3M+1DcLbz6fidW+vA
         wP6av8tBViPmHNFJtFCugq7bSeG9jl7ZDUtNKsIv7CpIy/nFzB3AoMyL1rKz2k2kBKr+
         wwj5jfN3eNc9NJSUnZ9rfb078DAFZb8c7oFJuph+jS683UWUScegrp9wiU/DFtqHf/mU
         phJE8PSjRNxFu4zw7lHUhDL3/8DGP/J4tDNykwTdXvZ9cbGd5YlS7hfgDH2KsCxiTxBh
         xQhGimjleIAiqwk8E5Xa65/vC9vwxOchHYZtqmRd0JBzYCteKQFBVeOoCw2BNPNfkHf8
         l0Hg==
X-Forwarded-Encrypted: i=1; AL+hErFDzV8S7nny+DyJ0UDkvAiTSkKoMnrtM+226iTFsR+czw/oZL4SQz/QYwe9eiNs/XkpfL7bCzm/keaUQMu9@vger.kernel.org
X-Gm-Message-State: APuU4Z+h3V2CwVoqw/ZLYYBQ3HHl0w+rWs9/XMNK5X9n/rAS5dS8P/Dp
	AquZcH/GHIvGFbEwRB7XMW97EYJcS4NdhhCcnxdCe4ZRQjFv7L7xbkbGENXYRRNHhPZPFThL4Vr
	/hvHoTi2YfQJDYAZOBIYvp+AjYWnPuSKRmKvShlPv6L7tspw+YIPNE4a6RHBB2zuR+U+P
X-Gm-Gg: AZFdTZfpJ2+pW4MFf/kcxRitx0c5ib79Kfmeo76unQWHaxg4i8nYD4WNU9lNmvs0BHM
	kOjLU0Fg7oqkKL9FLXoZC0PBDwb3yCdQZqo00WKLmXNilub/l6juLx4/i/EqsL4HesohqFXP4Os
	I236zE+OZ6yeyrUt5kD5YlADUMEqkk5ZyLYLj0BYka6llZZhyNmnuL2URsPwE6Wxzv47sTKcZa6
	GEqWCxHmvw3l4vncEiWvSwdxXfFh1WBja1USIpN1S8UyWrxAITbYonkXchKcFTDoe82EqBEo7t2
	5ZlSpWnLzfr59POtcvJqPyBtx35A/aWyPX/D7yCAzLOOexLguCMSUN8tpkf78b75Jv01QswISpQ
	MbRJbsnFl3kWeVJaOQSdVN3EaqUcP+HShDwnTU0DiU4BVY/Llolarz4tW7cR+Jd8CB/ixHco=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177671cf.3.1796032187830;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177311cf.3.1796032187418;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:46 -0800 (PST)
Message-ID: <5b3752dd-5c08-40df-b197-c418e97c6e32@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:44 +0100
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
Subject: Re: [PATCH RESEND v4 09/20] arm64: dts: qcom: sm8350: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d46bc cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XHo9SNCbuCHclOXYq2AA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: qPQvjLLl7JvT8zrXPkw-8iKgaoYjxA78
X-Proofpoint-GUID: qPQvjLLl7JvT8zrXPkw-8iKgaoYjxA78
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX9fHjDS/xRTi5
 Oo3+OLkhxAr+hwffZ7sB7gFHJh5GGqyOji2i9Q7Xfao6AWMaNfsefRII+nGI1e2ZJpaZ3Q6Ka1S
 GrWP3emfbCubt0JdyU9B8Kuuh8sHqmTazOOAWXl2eX63hwaRTJ+MuuKUdBycbAJqSHRPsJcMNi+
 WOefwiORk7tsxnX4DN6SedznaPBTFGXQq1Zvdos7o8O+oU1zZzqnsiHUjIt6Z7J35EEzvP+qUVy
 9KSXxJtsFE3t/TKelEEd5DjmzIVXc+a2xhFmH3UJlHz2lcCDgyNxlsdb5mKvbeoWWbzCuozUlYk
 vx6eN3J1nsLvvtUWn9P7KOj725a3m/FZjlbpNl/BK7TSj+azYyW86xM0JMCeQ3X9YJZyoOMQw14
 dLu5FiQb8hgFOHVjY13+iOe/0Yn+RYiAOyF0YlkVsLv59T1WKC85NBYWr12bwS9P8SEICwW2VF7
 +5xgztkED/TxnWHgl+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6m6/0CdVVS3b
 DZ6B7lhlRYQRRWR9LEB+TzQhVFNZK6fQSfv6lDlXR/xiQfadjb2dUngZbpuARUCrViWB6guIZce
 J+kG8GW7YSHZ8/Wi/CPzh3bjnPGBKIY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
