Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374275;
	b=qhUzfTkwhLOkjE5bgZ2HsjxM6YdLknjxBXU5zwLkMiXnc0WkEARo8jwuFghErzdBRU4e
	 TIYbx11c1R701dTuccCiN0NOf2PaUK7/92pY/uJBPt1jYdhvzavt/aF8hbTsJZxVNQIho
	 prQJlJL8PszexqVB2bGUJqLNxA7EROLT0l6vu6h9OvqE0UPvgi/Kna6+4G9bnM7SNPN3E
	 GS/O93Inl67j+bAuYzSUC4C31Q16wEho5EqcS+CgPk6ee72akojqdkrFSN+XGeSm0ktgX
	 3337RlI6EnDgilPHoavv3v6PguQn4xOnGv8WOQOl+Io7KIhez9JH3s6NvM0tI7SIQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
	b=Q6V5+sNZ+Eu1zqxNmCs2qeMuHDULUgsxmhkew1q2bh13FIzKoX42LeTm7UMDjCpbth/q
	 St8ooT1nh2XzsrjUSqxlT6q5eCNcTcUayZkDHNVGdarZv7hPhG+e5JCZRxc6oBw3qbwPP
	 pVrwrbIBI/luut7NVbxMqdcH0GcH+1uPlIZYTNScFQRm/LenepKVznQvYBq7u1iwgOVho
	 9fID8VEFozpbp+1v4eTxNZWP+yRhVnu9Llmu3Ln1lSbaZyDvmfZjiT5EZTtqv3ta5SClk
	 L3m5PVPZokqB4dAPtL4y1OZ91XMPK5lR3z59EaCIH9gLd+R55kriYjGt36/fAijG8Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BriGjwAr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA6F606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA6F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BriGjwAr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGS0o2352527
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=uERK016HrBY
	4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=; b=iBWehR3g2yIgkJM1czvG2G/UA8g
	g4LLNHTkM/OT5ymnA4lXFrVnE6Bi2OvLcq7Sv0LzWHbMrjw0EG/PDNkGu+D4ozS9
	tHKsk4BVDp+PkW7bcNS3sP/VjW3OyTcD0037g9y7iqdG1f15TMAaMYHN+X4LlwKT
	utGDoQbyKJIVWVX5k2Q+R1yWcFnALYSyxnYrkrywGRRzKkDrqT7idMAS7VaSKd7R
	54fj/bKA6pAxDLcHij18ABCcBNTlNwZBgDBkSdjEqmtRyYHIHmUkW8k/a5lfVbRR
	uES8U7QHZK5jA9vYD0s7A1RpaVgOF/ysP/w4nQBABWyDrMW7XVCHK/BRKsA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbpermhm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so11572845ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374273; x=1797979073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
        b=BriGjwArdtFkKFiT4curkoUhv4ixcI6+lMxfU8EvG22BU1jLl0uCLIeYRdneo09gDe
         mm9JM1Ubu4u9OkWAySeWsuC1NQCX21YmX/9gY7eAjzGJ7LiILPQT/THgDamcOlaq3JLE
         J6BihE6cuFYJ+hgq5osoiEzbuCBUbdgaxdB4LObbQvNwy0BQgVhpVMqLIQ8Dz8BBXMin
         h3FCvbCjmt8cdeNfwSD8LEtPN3/D/UhOb+StNdgnaMXIKSA2SD/SsNOvxzDUMnXtZ4vl
         uLq/r/X8Y86Hcb9m592q7XwcQ3OIImh+uCJQWVY0gz1nCBzJ9uWGZCqHTwGaE5lG7iid
         zVvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374273; x=1797979073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
        b=LAWmBynDUUszLNps31giyZstckMxNErKiQufuCMrarNOM9s3l0PreM+TRgNpKUhtzR
         bEf4EhyXwalM7y4jolI9xMOKyuviJ0JvocHYp7NL5CHOrsojBrErC2OgKAZbm6IGcJy7
         VjoKjTWUX7LOrjmQE0Fja22ZhLn024tm2mXv/Ha47cYuq+ANQKc1qAQXyhPe4lflUrqN
         UUxEMzEKp5DJk5ucYtJrDOJMnyaD13FatBqJLDOEUUOcfSEWE85Q95CRYxJ90t1HaZEW
         recW0cBFX4oNyHsgZ5ysOeOnebJOHtbd6w30gqCDznDmMvl2ixgD5cZfQk+4b7pKlYHk
         Fpag==
X-Gm-Message-State: AB4q+uGQVXENREp6rk1qYnFNJ5VkUtEJC2xn77F1yR1KrDE3fZuoc5oB
	roUaHQQ6aoVMihRFYPW7cSKUKUKGKUCk6W/RkEKvm0vBFtC1LAii0jqv3aj9bcEzTkyV9cBAgzZ
	ft3JOfEXLRj0ej6jQnI4jr02nSdxGbc3zs6DVSsY5OgFNW30iOzm5t+gAxyRhgrrCt36l
X-Gm-Gg: AZFdTZeyWAqpSeJMG7guabPNPsCg8lkywEHK1y5S1rjNHgewoXfFpnk0a060sk/3Ehi
	+gmOdW7OLu99j+P+BKzqKVAeOuNhjnY+5PGR9/jl9YaUo8j/DcyrDw93L5yXH4JEary6uYWnhkm
	M11sKvryg2dkJfGl3Kcm9AAMlVZnF1BlBFkUMJd2fsaOrOHqgUDivYn5DwZHEW+rcToqeZ80pSy
	yVJSBtK0G4Sn/ttBNoWVsmQkSJFdNvdGrvi+qI/ynoWL9J/SYpr7EZgb1+6vDfrrcuDIhgjA0bu
	uL+V7F7PbB8sByLr6pM8V11vASaJD9iwKW4AqwXCGns1ZAxc7Pjsp/5Gs5wd/JD01fYu5j9vmE0
	QI7veFMC2eBfuV0VwfFqhVxK+PnoNXtDeS443nXhv6xCq7b4uDSNTwtjnd66oLKCT8QMYoOPgvQ
	W5SrEA3hYvQB8ZGQQmjh9+tDb5p28G3MOXzfx67L3clm/XT3r/+bJuu0I8YmlW
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr6426585ad.54.1797374272860;
        Tue, 15 Dec 2026 14:37:52 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr6426425ad.54.1797374272381;
        Tue, 15 Dec 2026 14:37:52 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm29602775ad.13.2026.12.15.14.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:51 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Tue, 15 Dec 2026 14:37:32 -0800
Message-ID: <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21c141 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=nmAfNrW_VNmcky8pOgQA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXz08y2fx5QYoe
 2HVwtJNbk34M0uTuWJ6zwtFg2w7LVXSK/Me6RwtwVbHqXyzE+NnIILyvCmcP/9No4zDIGAtibhm
 EwApJFWZY/qfHNuYFzTm3UgbQQMbnM96wf9oTx5T7p5WcCn1OmP5lTUjMOgwaI9GHqHzOYher4q
 m9QWvEZkZ/QvVaVLp+lTj0rPZ4ow2QW3NnQQr7m5VG1sto32JrZq1J06Gx2vgzYy4cgwLdEf+Ql
 596PuZ/beef9cSXliIq6BynCAdHZNHyR2ER/SCe2SI46HiEh6fTNoR0jpYlRMc1+0euBy0lWfVh
 Cyv4a42LF9WbctsoMXiHSUv7hWQTrd5Ak9my0qkSKQs2m62zkGmtX0sCunTFLH1FCPhqrso/qng
 Ff7v2h/g6RSPIcr7IA1trwJLbNlYCf+8tkecV8/rvr2SOsw21mGit0cdQAjfmdrwjSp9iCbJ6dM
 U296UJdzRutmpbyq1Tg==
X-Proofpoint-ORIG-GUID: 2T5Xfs4_OcMrgWjt6Wz0C1w_1jxH0-HI
X-Proofpoint-GUID: 2T5Xfs4_OcMrgWjt6Wz0C1w_1jxH0-HI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX/VJrx6iFtWfe
 E9wrpm/WNPCj+4dMP0l27iEBlq1KGLsRi+HF27KwfKSAzCqjmWCRGrFoCzFoO+51JCr/TO28Azi
 AgXk/N4I80JH0Swm7b7XCDfAUiwUAkg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

