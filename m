Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296507;
	b=PDB9dSZPas7W4k6ERiIIqOADaeADcmlpgpQp7IEEI7rXfiCUZmoa3bxQbc+mhWEyskPI
	 QCK0+faUMVEx5MY+ZtAgDLdZAQKcvQa3HXeoizrTH+4ReEhZ1abOUBcyXiLR7PkhAC9Qm
	 p2F/8WYBMO9HzPt1nyLNRaymsXPDtI1jLdmxEPDEVtRr+Wm4k1O4y9qm2HPfnZ7oBTbX/
	 N17SNcR9q5bl9P2kA0w52a3QqhNB69IIwQya0/QJFP3D/4do5clvog2XxZnxLAd1llg77
	 PRI1vPF1i3siHWJmKJcnbdVQITq/WURCFgsFa9sKzB2CUynUq4/cD1A13v2CE69s0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O+oohmCydaLD4yJzYHAgmHhb8ZoRXATUxokfP35VsDk=;
	b=hFgL9wep2xx9tS1ikY8UXkIqaxUuM1jCAw4Tl3o4y5wIMpVFSslMToXG8mzyywhdB0bo
	 PCHYecZ6K4hEdCXrua6ttKHvNTApY0SAb7xTzUOgojGHa4+laZIjb4djIzjL/GM2QRz8H
	 UZjv/QVetmAi1F5a5KpJjV73jcSTsbQe7rcCDfU+ViWnAV5z52yOvt5I660kp/jFgd0A4
	 2hmlVBrCWPj9rsHu1+x6jZbn+MLTjOPaBIkgZJQ0CYLMBmKy4UZ6GtjyVQPwXzsZ5JXy6
	 EKggvIIeIclJUc3hvYew7M5NZ1xim6l0ntWaVUGLxCKSmsA3KHUnTAsIFY63rl3ibsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVfzktZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsNAuMWQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE750606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE750606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVfzktZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsNAuMWQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6PtK732621
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=O+oohmCydaLD4yJzYHAgmH
	hb8ZoRXATUxokfP35VsDk=; b=EVfzktZ2lA1XLubez6yTLGnOApbCc2cyeUVE2X
	ZVUXyfEOxieLs17B/Evq0k8+zSFIjaIihKX9dSwhkJE4cn0Y7tq+jKPhRl569oCf
	fDghggspsZe6+VGBjUUhD8gS1eJqE4AGHRzEY1n996TNQs9TP+e9y2SdA07utUjw
	/UqVbShfA24FsK4N2zDMfdabT3qiY8uv+Ob2+Q9m17HDY7A8c3Idmd0lNJgmrv9s
	81SMIeIqoDT4dCFMX5MPRJ4YyWlGfj883RLKDTkBkA1Mq/2wxsroJsDgMakOIHZg
	5DXxR+n4mqhBGzhfoRDSaxgli6WGr+H+DPf4yJMOFBvPw0Ow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ku4ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:01:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so169577a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296504; x=1797901304; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O+oohmCydaLD4yJzYHAgmHhb8ZoRXATUxokfP35VsDk=;
        b=RsNAuMWQMOBbrGNCUDSmwJYi1SJwG7xtMFFm0W7GYIfNHF6myjeoeCMIzZyFo06E5z
         nN+mpmHl8+OwLHcSAM/1QdRL2+onwFT08Cbwv55726GmJU1LHMvwgw7ZeDnSCTBOmshu
         PAe8f/bOizximL60sPE43r/7aZVGVb3d2MXCBRu9uDruAevEfn7Uv1dtabfRRzugvmrp
         gYoyP48DIzZbyrs/BhV+rloJc1/F6gnkAe7wGymipZbQyE89+0HBMR46W4V6916TRXVv
         yehhzuGlS3F0PgCzOJnxEQtV/3f2zkCaxlNGLDs/mKudUbHN7r8UQF0JXNn73VKfS4VV
         0tNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296504; x=1797901304;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+oohmCydaLD4yJzYHAgmHhb8ZoRXATUxokfP35VsDk=;
        b=nSZwCbwbJ8pJz9edDqqnQQhU4yMnQXLeFmx0HLN7ibIr2uDmxMcPsdpMrWaLBws9fz
         vU1e9r+xjW/pSEf5q0Wu4Pa8LBHLGitK4S2ia3GeHJ/O8GZYeNqH4aOH5yOL9/8IYElr
         HfH4bPRz/93O0f6qy/ZlKotyX1gJxSGt4hF42igFaNj/TKJJ674BYhN3HXmKJsdB51Id
         cNrkd+jFH+ISOuWgUAl8r6H79abcX2Pwg0+en+SBMn17te83qcWIMSza6OcB6OJSuDFU
         icrh2FLxxTOhOW5C3LzqASZmHN7swakuWMgU4puGO9NXnBD8R/yJPeCbo6CwYmynnmvn
         St0g==
X-Forwarded-Encrypted: i=1; AL+hErEuDEgC7n8LuxBeE7AmjlFcxZy7+AOLZ7YlcsCcqjX4IaVXcMFG7t88gbZs6juergT6HOIG4aI1Uv9V6xzS@vger.kernel.org
X-Gm-Message-State: AB4q+uFm7ENmdM57ckR96W+BtmEEjQYxCQ4SjEsxr6fSn/iAlrDApcQ9
	vXRLYj3+IY81hm51fbWOECKZWalW8Vna1cgvgcDBZ0Z9akMTZbnFZp/O6luK88vuDngu91C6s/C
	H8hLYF97v43Y3Er+/Xohi1Eohpj8liZnn8+5Z2pN1HaVZWZswKYJYOvNP8aYS9NqSWtdA
X-Gm-Gg: AZFdTZfLCZTIRfUwOmqWpUGrQS8YsiUhSWWbrt6B8R6wc+bnUBxpN2QJ3bu6YR3oUf8
	1MvRCJsGXtz0xYNJNZiadsQp6c6LSYUV+y1VoOpmSDdlQR6hP1gC58PT5GdV2WazB/x4CCAvK5a
	71+Y2GBB6xmMBoOg+ajt2K0hvl0TdcAYsOfPxzUXFDbEhtA44uLl9tX2CaUPm/4iHeaqIQkS7m+
	/pL83NBdAnbb44sGmiQ7w/LM7HkFc3iBrhK1Cv9XOLEmzFiWuHaqz9b/T5dQjW3zHaFoToY4HJ0
	ORwYB+gkZElOXJNGXlnYY7yJiwrXMb4KvMCmaXn9Aip/VVFgmnBuwGadG4A8Vwk34rei8KIxfqD
	smpPzYaR8OmqSN2mRFhv6sZ7jfaaaGTxy4+xuZZARDRINUlBdXOY5Ii1xBlLyLKnVMzy1gt4R7C
	woVWxWxpLDw6xo08ieLKexmr6b63dmfPaDGwfPhZ8MrO+o90bgbg==
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b931357faemr627453a91.54.1797296504333;
        Mon, 14 Dec 2026 17:01:44 -0800 (PST)
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b931357faemr627412a91.54.1797296503708;
        Mon, 14 Dec 2026 17:01:43 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:43 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v3 0/9] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Tue, 15 Dec 2026 09:01:16 +0800
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF6RIGsC/5XQwW7DIAwG4Fepch6dMSSEnvYe0w5gzBKpSdqQR
 J2qvvtIWk2btMN2QTLCH/59LRKPLafisLsWIy9taoc+F+ppV1Dj+ncWbch1gYCVRJCChsAXcSY
 WoXPCD3MfkphPaRrZdeLrmddlZUswhioqMnYaObaX7aPXt1x7l1j40fXUrPymPq9q4mOcOE0id
 4x8TmJRD1XqB5Sv5zzodNfuFA1d106HnbdccYm6KslWRvoIUCmpQUtnYx1DicZE6+VGuYmanO+
 wM8qhQdQU0WvN4AJ6dA7qSIARrXIq1hz4Z5fSNljryRIZTbV3pQELADFiDApCjg86SF+sgZs2T
 cP4sS16kdvg/93pIgUIkmUAmdfriV+GlPbn2R3X9Pt8bD8t+E2X8Gcdsw6gJFfK2cz/ot9ut09
 XdVGOMgIAAA==
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296498; l=7217;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=wPaO82kzwYVSCe2fmDRZkwjh3zKWEFbwLQ02mC3XBIE=;
 b=hwwumqpQi795Zx4nVhb+CH44lE0giqr1U1H8rQQAHpP1v5s7syH8ZYsL306CRCW6Rk6kiyU6o
 MmMUxHjumJkAOySF9JrJMZxVCc7TkWT2p7xReV4udYdZ8ZXunwk/vh9
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX0kMfiRKa0hCG
 m+2gKeThtGJf6O6HIn6ZzHtNGzD2+SoskR617YUJzPlaBZsxaOqAMMmYazpSj7+zETvMzzTKH4C
 eorlxCgo6SmkoPdIztOq86YZ42kPmw4XhyouhUrKulDZotXV0nrix6bFjtiBIfbMpdZbsFcbP9Z
 3HX5qn1ty8pxY5POtMoEiSEsXBT7bX3gCD/j8IOFbkpTjP3oddf8WJuN5rJc9FoyIWMrmIZN70i
 FyfreqC2Xh4+1v5vu8y9mmOryuIFOKB5VgFA16gezubS3Emgbh9f5XEuQJYL0/KfuQfuUQGSa/H
 u8a1WO6UBrN1uRd+HXZdCFR6b1j1NKm17IWUzGjRUuUz6lX/2RfgycZvEpfWAxaHOqshyDA9zrb
 2jNKsOt/XoXw/09SNRv2NsB+rocpr4Eun/+x9fMXkJt2VxOZ6iyW8HtXx6fQqpRvN0UIahdd6T8
 57yWwKsSuSqBQUnlDcA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b209179 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=F3oKeBW142EYJxtZ3WcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: P61tW3nL0x4rANm-HpqZTnXfqSQQLdHA
X-Proofpoint-ORIG-GUID: P61tW3nL0x4rANm-HpqZTnXfqSQQLdHA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX/3cxRM7H7qPk
 YvtpXaQKXoYY4uqWTdGsdx6joKaLeiojhgSSQnDoyCWVOi32pzUnYW+IUXlq6Xhf1gyKdGikX+F
 Ux8jD9hBNAu0WZWrc5sOrL6HBcfuhCo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

QCE can submit more input bytes to BAM than the programmed crypto
segment consumes. CCM decryption can also request more output bytes
than the engine produces. QCE 6.0.0 additionally needs 4 KiB descriptor
FIFOs and initialized BAM pipes before crypto configuration and data DMA.

This revision retains the original eight fixes and adds CCM result
cache-line isolation before the AEAD changes that write request metadata
after mapping the DMA result. It addresses the v2 review feedback while
preserving Crypto5 ordering and byte-bounded input for legal SG layouts.

Base and prerequisites
----------------------

Base: next-20261211
  b9e6e52465c9671bf006314041a9f8fd5277f9b1

The series applies after these two patches from Bartosz Golaszewski's
QCE v15 series:
  crypto: qce - keep the device resumed until the request completes
  crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

The prerequisite commits were rebased locally for validation. Their
parent-removal lifetime review remains in the prerequisite thread;
this series does not claim to resolve that separate issue.

The FIFO and early-initialization patches also change BAM DMAengine
code and need coordination with the DMAengine maintainers.

Changes in v3
-------------

- Identify the FIFO quirk by QCE 6.0.0 rather than SM8850 revision 2.
  This also covers Molokai and removes the socinfo probe-order dependency.
  Leave the default for other versions, including fixed QCE 6.0.1.
- Flush the BAM pipe-enable write before returning to the client, make
  the public header self-contained, and recheck the fixed direction
  consistently with descriptor publication.
- Preserve ordinary BAM slave parameters during peripheral-only FIFO
  and initialization requests.
- Initialize Crypto6 pipes once during powered probe, after version and
  FIFO configuration and before algorithm registration.
- Share the Crypto5/Crypto6 start sequence across algorithm handlers.
- Restore ahash caller fields on runtime PM failure before dispatch and
  on a rejected enqueue; retain accepted asynchronous/backlog behavior.
- Borrow an input prefix that ends at a mapped segment boundary.
  Otherwise use a chained DMA-only table sized to the mapped prefix,
  without remapping or changing the parent mapping.
- Initialize complete AEAD and skcipher SG tables before cleanup can
  read their metadata.
- Give AEAD input views their own SG table, because CCM associated-data
  preparation can already use src_tbl to own the parent DMA mapping.
- Add cache-line isolation for the CCM DMA result. QCS9100 testing of
  the preceding candidate reproduced poisoned leading tag bytes.
  The isolation fix then passed clean full-selftest runs on QCS9100
  and Kaanapali.
- Remove the AI assistance sentences from commit messages and the
  internal document/section reference from the CCM code comment.

Changes in v2
-------------

- Add FIFO sizing, idle-pipe initialization, Crypto6 ordering and
  mapped-prefix support around the original four DMA corrections.
- Advertise ahash request-path allocations with the correct flag.
- Bound zero-AAD in-place CCM decrypt input and validate SG counts.
- Preserve upstream mapped-SG accounting and RX cancellation on
  descriptor-preparation failure.
- Add Fixes tags and correct the author/sign-off email address.

Previous versions
-----------------

v2:
https://lore.kernel.org/all/20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com/

v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

The pre-existing destination SG errno inversion remains a separate
patch, not a prerequisite for the current selftest series:
https://lore.kernel.org/all/20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com/

Testing and limits
------------------

The rebased candidate passed a W=1 ARM64 build of QCE, BAM and QCE core
without compiler warnings or errors. All 11 cumulative source prefixes
(two prerequisites and nine fixes) also passed W=1 builds. Host tests
of the actual helper code with mocked kernel interfaces passed
input-prefix boundaries,
allocation failures, Crypto5/Crypto6 ordering, and ahash request
restoration. Those tests do not replace hardware validation.

The complete v3 candidate passed all eight automatic full QCE selftests
on Kaanapali MTP (SM8850 revision 2.0, QCE 6.0.0). The tested kernel was
7.4.0-rc6-next-20261211-qce-v3-gb9e6e52465c9-dirty, built from the exact
reviewed source tree with the two prerequisites and these nine fixes.
CBC-AES, CTR-AES, XTS-AES, SHA256, HMAC-SHA256,
authenc(HMAC-SHA256,CBC-AES), CCM-AES and RFC4309-CCM-AES all passed.
The collected logs confirm notests=N, noslowtests=N,
fuzz_iterations=100 and aes_sw_max_len=512. Temporary diagnostic
instrumentation was absent. The complete image build also succeeded,
and its kernel, modules and UKI were checked for consistency.

Sparse is unavailable on the build host. No DT bindings are changed.

OpenAI Codex assisted with review-driven implementation, rebase and
message preparation. The requests were to address the published review
comments and preserve the validated QCE behavior. Hardware testing,
including the Kaanapali v3 regression, was performed by the submitter.

---
Wenjia Zhang (9):
      crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
      crypto: qce: Bound hash input DMA to the current segment
      dmaengine: qcom: bam: Initialize idle pipes from slave config
      crypto: qce: Configure Crypto6 before issuing data DMA
      crypto: qce: Derive input prefixes from shared DMA mappings
      crypto: qce: Isolate the CCM DMA result buffer
      crypto: qce: Bound AEAD input DMA to the programmed segment
      crypto: qce: Size CCM decrypt output DMA for the tag length
      crypto: qce: Bound skcipher input DMA to cryptlen

 drivers/crypto/qce/aead.c        | 183 ++++++++++++++++++++++++++++-----------
 drivers/crypto/qce/aead.h        |   6 +-
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/core.c        |  49 +++++++++++
 drivers/crypto/qce/core.h        |   7 ++
 drivers/crypto/qce/dma.c         | 107 ++++++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   5 ++
 drivers/crypto/qce/sha.c         | 121 ++++++++++++++++++++------
 drivers/crypto/qce/sha.h         |   5 +-
 drivers/crypto/qce/skcipher.c    |  69 ++++++++++++---
 drivers/dma/qcom/bam_dma.c       | 160 +++++++++++++++++++++++++++++-----
 include/linux/dma/qcom_bam_dma.h |  24 +++++
 12 files changed, 626 insertions(+), 115 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

