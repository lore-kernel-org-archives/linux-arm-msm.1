Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463153;
	b=BM/1cBkVjRGVjz+/6Laj1nz2ENNL1bNv96Kr5yLlA0HTnkEB05ZkOgUatRX79Ql2Kloh
	 jX0N/zAikfPGicXYaRV2Ju3qWJtVtvpz0BAAsVhjiuuCVVVLSYGrXWsldXakD5pozzJoB
	 AOLH/PwTzEYAy+80nVQsOfT2u5QuVfyANs9deZPkjmEFliBYEwRgAOIYlu4swUTeHrWDQ
	 Wu2TcjNxYq+cnfPwaJG1JFdNbtHnRrt7UtVpwI3wptZlabu/qz/iLcv7WZEDyrR6ja9wi
	 hSuEL8yrPF4WET/ZY94KqnX9M18iGjTAh/iION0Jkt7m43FUXiVl9HrRdo1Y4rW3QWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
	b=1tAw5EzTHSWjmor8dRWak/+q9q8IlxuTQDy8I6lE3CFusHunXryHzYANiIvCqcFW2V5p
	 Sv9WMypSWuVZ5myKqF+Wea9oQEvm1bun45L1bcmpWx/a0s3TfSG5HIwhPJ4QyqCqJBSyN
	 aB+hmoAvEGI2TGIARBAe+CPtA9BcvWnBfS3xrTd03mpBZcm4QuLzEQ9GAPZRzzBJhGHdp
	 54hP/SXwUwuip2oI2lVU0nYNFdifq6RZ430s4Ah3JBV4yONq8TzdQ0UP9+BWcpyOAO3rV
	 zgWjY4sdTrwqoa9DzrrJ1CHQZNatmXDcKj4YA9imKFd+AnLPCRN+q5edIMLmPgyahXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H96tW904;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EBC606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EBC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H96tW904
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6xlZ2040079
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=; b=Q2J1ctlvyD6JanjF
	iyV71D9H0Wx8OScILh3s+KmBoDu7UqBM5nCHe4Hyle3zwPgz1xsK//O2yR9biiZg
	f0EhMVbZSDnRSPZQT+1QJkq6FMZCKmhk5GxjVEadNb1fSH1ET8CkprNDe5IZC2l4
	xnXqFvSt65aghlFk2tf66m0SmxyHNFyYi9uqo1YYWEITA6g/cUsUWeyk+d1kqmy1
	16kIshvpzR6az+U/JlQXbkjZocvvNuXZSYR7JEJzzT5RWnrXAeIe6LP60NQ229wA
	IyIDR8b0Ja6aP8uor7JpaJtLI5jOL28vhJdWcNJ84ju1684orF/RvJgHl5OJ/UGj
	kN8D5A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c926b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so2108245ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463151; x=1798067951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
        b=H96tW904BtqxWQdRvSFcjqZ+ZTg1xV1HpeeJZZ4u2C+EwCyUiz6vyrLEUQ0uj6cQEB
         Wiy1zrNgBNZA467eDZ3tl5CkoMV2GJZjg/vfnak8ZY3dKNGkFUQqxhELjUhXH3Jd21qF
         ZOgJoD/OKV0gyAcAVuSZIezZpwPTP9LE4zUkMsq3RDo7LY9CygZwidYqB5l7OKzzMHVT
         qCY4yNaOjLtHNyjfepQ/FPVDVYEcZKydCEpkK+3k0/PVH/Q9iTFiMh9NSiWDuxNBDtoQ
         s7z0ggm3EiyCjHHD+CruCGVVzPTmoMBamRF19WgOKghudw/iJQNuGVnybj8cwWeufGPn
         h39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463151; x=1798067951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
        b=CMueod2L9OMkywgiyf4N4fRbi7X/YN/v+Ywzc1Nhk1ECGhVtsabF4BSr1LkncmdLyK
         vblhfoMvhgUb/7HFfbcpu+qY4qO1oHtKnJlL629XAe7HyjkUQl4gb6DtBwcgbrzShcFJ
         XeHzrvuPUfssE/xTwWN9YLEccPv1JRwJrlJXI+dAVFkEw4X8E5jRHK3cnnbMMhU3uhiW
         0kelBiVcFrWy4910MnIRF7Z2jEflzr+3L2QtV9O6a80vlQ8ob6bZZhAaWbe8po6dSO2L
         DcmioEJY6l3NbaKrm0MijNg+zczhL+MOg+Faybu8QRXiJZPpjtUjjozOPh/tu1mRJDJJ
         t+uA==
X-Forwarded-Encrypted: i=1; AL+hErEoi9BxakyVY19ZYGcL5jWv4A/KCPTLmVgveuXNstdcEns21Njpgf21tX60pghl2sG/p39p4gM/rwrZIiUN@vger.kernel.org
X-Gm-Message-State: AB4q+uFMi4xB3hKSxXzlMOuu9Kvcx/ujB2+mkSg/vjeqnuyVNt+6i6al
	7HuMuNhDydjQz1Is1++H15Bj1do8uVMdp2C7uXastdIZzzYdaLhjlbi/uGXj9io/XFjfjjXyQL6
	Chm/BpHIVvcF08d7UGMSP7O2Bd1lb9aT5jUFOpYGzF1+0YoWbev5GbuUi/uQZ45ruxDuY
X-Gm-Gg: AZFdTZdb8l3LWd8pBohxuudOrbWw+KlqmtgoJ75ONc9M26zpxyFXo+SAaGRMF83yjOa
	9B5dxqYuZpaHPwpegf/aCHbpmU2zCmmA0IV4ZZyeCgxsj1amiityWfjptXjYWoN4K8nywBTz7mU
	Vuuwh976I9r2/Zfml8dxcjtSjkR9vfiqzaDYfz6iQj/WyyF2eDfwbSbUhz+VpPkYPj8eeqi+0l5
	CWICLeph6cdnSplla39jphJvhl08C+0IZE+M5P98iN0mSHr8TmCbQ0oCKYDyQnirXrkMUZ7bNbJ
	b7tDvH7XGukzbWb4/0KfQIFVIQSJPAs3vR3rn94m65kYJecEI0Zv6Oy+ELooqYT+qzV6N6eWOYo
	dpu3tNFg3D5vCjWwCM1DzGYjKZRMbqMZC7LZ594Z4gFjmkD3DyWbi80PMlLDN5kub6iZRYcS/GJ
	JD0FnEIsqV1yQFyYSqtv4vKqWwB5hA1mqHjhqYdts8/OgQ57MgI0mtyiZre7ZTuR/UNxFgwd8=
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr544365ad.7.1797463150765;
        Wed, 16 Dec 2026 15:19:10 -0800 (PST)
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr543315ad.7.1797463150244;
        Wed, 16 Dec 2026 15:19:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f540212798sm4300915ad.8.2026.12.16.15.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Wed, 16 Dec 2026 15:18:46 -0800
Message-ID: <20261216231856.42175-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 96EepuBgIBCIuaOtydJn6SlrjgdPeEuA
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b231c6f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=nmAfNrW_VNmcky8pOgQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+LQ6UBZ4GPC6
 HkprLaXqDeVm8vAlD62ohT9hUDeo0x02DhKqaLYIVh8tiSgeE9UNz4cqcm/VY7WCIzo3VOEhfp1
 D/61CMquIuqSb+aRDiNVmu54OpP2llY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzR8uobQL5Ixi
 vUwGE5kZ1hmvFhParTAL6QB/qs5Fm2Ww7TyrZueDQMUcD5KQ0hA/6J4YO94IIYnZNwzcVyeNitT
 5CViV0bz8YgrAhMRpD3X88elT5EgW5xsjeh9+A5V7T0ku0l1eYplj08ytEO+ZfYUTye/VYeFane
 vDJPBkTmYCvi60mrA9Fr+yv2ubm49Ca8QwIDg4gMOnTkoBtnKQjH6AEIVq0yd374vhIX7rRHG8M
 z3ytmTz1V2slQzQ+UoHoYwk7H4LqwNIdN8PNmuUoh7PFncvB80uSTXf5ZjXLNW854aJBAHeHuZX
 Wn/mQW5nZxFKCmhY7n8NIT8FUcby7s3318C//2e+9amoe0RSRF/JkN4Kr6geLvoqx+iGGdZ5b5a
 xiAS3FbAodUSlaHEvQ+WBjapl35rVglEgitsn+5Wzob7PSutzVxCZ6vN2nukt3WIdaYCyXGMP1B
 PltHnZEh9G2VEz2MzvA==
X-Proofpoint-ORIG-GUID: 96EepuBgIBCIuaOtydJn6SlrjgdPeEuA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-fence.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index dd07d128adc3..93c04555495c 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *fence)
 		kref_put(&fence->refcount, dma_fence_release);
 }
 
+DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dma_fence_put(_T))
+
 /**
  * dma_fence_get - increases refcount of the fence
  * @fence: fence to increase refcount of
-- 
2.56.1

