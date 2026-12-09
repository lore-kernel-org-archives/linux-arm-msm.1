Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841610;
	b=c5smTsAygB8EXo9PQ2sdrk/K0m5l5VqlKR4Xd9BPGnebOc3r9+pHjhuhTsuk6EDJQmFD
	 uXI6WFIqyJCRTEuycvY5k+e6kEMcTE/Sl+2CcTH3EqziUzgm6T1r/iz5O40z0ql9Gtn+O
	 9noZL2sKvgUSaD8h2+q39UtCxlH3bheIaAzzHHc6v+DPY6cqOin/wLTO/Hmso0VRS07g7
	 r1fhjLbOIajFUfIPalYgIIAxnmvQqnuWj+K5Nh2NSz83MR1uCUnAYz34u/n9A33/11rbp
	 zoUhEnmmeJV7D4NXCUwKgXIsN/A3ogPX4NeaESiStbe0SzhwEDA+93eXWTczBggI1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yHbLjkSKvgtFOVyIGWuTBynunZb3eK0rCj1FqIZPOhw=;
	b=dPq39cUJ2oBZiuYs5fDzsaxP57IvWy6sUTDN7obE+8NQQn3l1bRLkiDeom6KhWh+3Hwu
	 Vsgnbrs8Ad3zfAEm4pbWdIW6hIWx6Ezi4oT9BniXQWVzt6yIcUJYw6ruAnCr8sTQQvLEA
	 nz+x4XoGjW0hNq0aAH6I58n9LBmEbVnG47hFFKuUs6PwO7X7Hv9R/k2T5ZB04F1eus7Qz
	 Ic6L+hlXFWib1wm7/JVbXJTAH6kNEGerFvc43v5/+41tBvibuDk9TrA6VbLLCBelZ3b8H
	 rzS4FjRAlen2XLalVMR+emjBf8PEN7VyWmLykbgW/PMU/1wY1QsIXxW2vO46hfLF/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3EWEw5l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGBjl6v8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18EA606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 18:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18EA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3EWEw5l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGBjl6v8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgH0s3018636
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 18:40:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yHbLjkSKvgtFOVyIGWuTBy
	nunZb3eK0rCj1FqIZPOhw=; b=a3EWEw5leY+rRpvwM0SowuUZ3vDGmIBFc9gegR
	JKZmbQnQ3c+RHvI6ROX7gVejtMqGRgR+izEjd+CbqSD+RN6UNW2T7mBLbDQEmgK2
	V/0pJqGVUW55UXn8BbGCbrsPW8nQdFqnyvPST0fc8Oh+kULMcrHkOKdCeyf9NicI
	FYxAfGNoQnSQvrcLNRxyuAndPhQ5jDMMlSoqpoPrgxj8+RYKawWI96j6FP588k56
	YEqxk1F6NQuZFEIHAE7V0ypONLrZyLft4UFAFIOJIaX8c7UCL36zhRA7BgOVi2B6
	A/5PIpxMCClzE4nQ1OnSyCpczjgNM2CIGoTtLCxy23Yd8a2w==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk02g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:40:08 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce14038fce3so764701a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841608; x=1797446408; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yHbLjkSKvgtFOVyIGWuTBynunZb3eK0rCj1FqIZPOhw=;
        b=aGBjl6v8bQqu0p3P0ATQkRwg9XSM3yIij1xNKSDphJ+sdzx26r0eygL6lXcMD4xMI8
         LqGcW+b2S3/UUokYiTnWmI70VH7j8WliFHb+dOufWPj2jBc9tnK6T1TrNa0s4jeVzKUQ
         F39kAY2Trj3M+UvxJ5TULfeg5VrogihEh3WHmIvXhfZgWsJeK//OPwpKpZ9F/FE9eiFG
         PjWnFHcQt/YgZuR8t3StkkAEzjvR7A8rh5Jz3f5DgsEQcAM9cxeFHuah9Ph3EUA2jBA2
         +wSXnlWFcviaeDd3Q45vqfX05FlJkEeHb+ueqhU/MrYP+tW1RQiCcldRPvGnSDvO2aAc
         F0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841608; x=1797446408;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yHbLjkSKvgtFOVyIGWuTBynunZb3eK0rCj1FqIZPOhw=;
        b=KuSq4kzKkJ0RRBZrbEOy09ruyAkTxSoDWI6Y/VkEEEuH+GraBGdr5f6f+hdepJWc2y
         W2mWui5/4ndLFpENH3iQPDzPguPv31ByKWdnx2AhWqCM+5jfMmd1b92A9AXb7rzf5uah
         7OVpDU0Renr2OxAlOYDr2b1yzz5ZscDGUOFa/NvK/A09eHkhxtiWL3uSi9DEMy5nqv9h
         91OS1vMP7qNW7buqjCzVeXYLIpDW5bVIXDY5zT+fgE5kbf/qY7DIi0+7CIsN0GuuOazJ
         DLXaPEgeRypIgrva+kcYYGX6vvKk8vRtPHVnt99Gr9tZ/ZF1pJduAWc0hhcYeySmiN8K
         fY1g==
X-Forwarded-Encrypted: i=1; AL+hErGwZWrDEWwor359iJjmlEP9M6AqHiv8T9yrkTWe1CY0WsiC2Qgv28Z9nYoWqUNajdAT6Kcnx0oEDTkDiVnw@vger.kernel.org
X-Gm-Message-State: APuU4Z9wV+T8s/gKpDuOW3HVX+l0sntioDH0xLauOPyp2NsEpEDIPB7G
	+AABC16mu48dEW9RKCbsQXwWwRUe+KJ2nvz5p9xbiQKxhqca4WkttGNThzn+E8CPWsV+GsJ+LZe
	MyTEAAA6Wr2OsLkCjRL76Yz9JX9nHfRKgJUd/JcfVqTSCn6fwSeZQroQthLAHsXBpb3Mz
X-Gm-Gg: AZFdTZc9tKxM/Je0KMSyDJw3MUBmn7kdwSEVV5PhyaYH2D6d7QqqM7C6THOJdkxw88C
	ODcsITi2J9YvaevKXmBTCDlRQ+w41LbbfNOgMpM5C1mOEzd5+Zqr81j5Hv06lfhr2J07jM0mVxb
	it4T0oFa+L/6T12qy0lVpMWDMR0iwurC8SDZqP06s6FQ+XN3Vcx3X/dEIl2X7Cyx3SMeZADM3LN
	NUK8re9Zw047dPwNHzowC0iiPwr3n6CKSVCccyfKs9pW2Rq0qYi+Ll8tx/ogW/qC49Bv28G2E12
	OCTQ41OxC+GIAkfdiFWixLjvDrCapGh5fEXNE1XTsKPV/9MsTYzR6ZqPgmCzwsTcNwj536nTQaP
	cEgridx2HZuSRS08tqBW0AszrIDcGJOKbPjyJMjmGTit4tWFfUrLmxXCQXF3/TytGoCrqhuIrrU
	uf7J1uVZP5QCF6dkwMCGSzilGpVL7IokmjVHD7i5TVyxer+Q==
X-Received: by 2002:a05:6a21:8cca:b0:41c:1a22:6b65 with SMTP id adf61e73a8af0-41c5bad339fmr4022770637.66.1796841608291;
        Wed, 09 Dec 2026 10:40:08 -0800 (PST)
X-Received: by 2002:a05:6a21:8cca:b0:41c:1a22:6b65 with SMTP id adf61e73a8af0-41c5bad339fmr4022737637.66.1796841607769;
        Wed, 09 Dec 2026 10:40:07 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:07 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v2 0/8] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Thu, 10 Dec 2026 02:39:28 +0800
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGKgGWsC/5WQzW7DIBCEX8XiXFLA+Iec+h5VDrC71JZiOwHbS
 hXl3bt2oko99oI0wH6zM3eRKfWUxbG4i0Rrn/tpZGHeCgGdH79I9shaGGVqbZSWMCHd5BVI4uB
 lmJYRs1wueU7kB/n7LdiqdpVqGqhBMOySKPa33ejzxDr4TDIkP0K34Xfq+0bNdI4z5VnyRKJrl
 quuXlitXiS+X3jT+Yl7smAahn4+FmzKxi5gG0rtTE3GITlLwRJ6jDZGE3RdlTvKz9BxwGPRlN4
 0xljgV2tJeTTBeK/aCMpE40pfxpaQ/k6V1qFzARxAY6ENvmqUU0qxR8RSIedXFnUQW+Kuz/OUv
 vemV70v/t9SVy2VBF2h0txvAPqYcj5cF3/e0h/4EKfH4/EDcuwystUBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841602; l=5800;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=kXmiG0anp9aH6t9l7be+NOOqfPIDlOHMAgmq2anvdsw=;
 b=MKhAoZd3Bgbk+UxlCm5P3tzigCTYLZerLUb5hHOIyImqnbSGQFwL4+zed4aHi7Zt+cBL53M7r
 3aiYvpOLuE0BK2n6EbwckrRlmSOTcCz33dFFaTRUT+sptEpdMVVX3KK
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: 5Srx7Oomasa_vvplBo4WFOKxvSAXYSgj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX75mCBjnevaAB
 K3+eByX5SqfbNDOIG4rx74wKDlEeSgKPBkC2+zdpT1RXbaTesSUdsmvfG8afSGarAl41Oqn/7no
 fgzxRLUSB1ykZIetIrOrW53Xzq2W09mumOuCePuKi4aXjhyeGFABz3hlujNbtspmIkzqAgLsUHz
 sR+Y6xa/el3x+L6nue7NlqSkUJYH6ofrajUUD7GeXknSoVCqT0lYn7Aamg7Przd/JjVZSBp2sSF
 ReTWU0DmLTUHGxITBbZtHfHHBX5fxmzNB8GHcn6XWEhZv4DBXFbhJGkS+dgmjyZFCDO85+mig3r
 gz8UrF2PG1LtKNLOEWjOnoWOWOMw4VdLvp7wGyXaUDUFg0Y8JC0gYRciP6Qu0xHlImKuOA4Xv0Y
 P7TuRGXKKivs6X5pVaeMh4kuPNE2priKdVsBvMtfMKtIXuwvM7+LJMJcKvMFfLQ49Mm9EY+o1KF
 I2qE88VqTYtr2aEb9pg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19a088 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9M5ubOPrapZPlGKgbJUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 5Srx7Oomasa_vvplBo4WFOKxvSAXYSgj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfXzfdtj8BQB/7Q
 rcWcSJTsrn9LRpXD5Jw1H4SheVzP8s8JH4DvWX6kB/mMYBzMIFmSjELrnuLxXWjFMeQf0TsBf0A
 s4u34TsGGrPo/7tAXkwTFwuemRpzyGA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

QCE can submit more input bytes to BAM than the programmed crypto
segment consumes. CCM decryption can also request more output bytes
than the engine produces. On SM8850 revision 2, descriptor FIFO sizing
and the order of BAM initialization, crypto configuration and data DMA
are additional requirements for completing automatic crypto selftests.

This v2 retains the four DMA corrections from v1 in patches 2, 6, 7
and 8. Patches 1, 3, 4 and 5 add the FIFO, pipe initialization, Crypto6
ordering and mapped-prefix handling used by the passing test baseline.

Base and dependencies
---------------------

The series is based on next-20261208:
  9506959bd8b31926e29de94eb4edadf4ff2b1653

It requires these two patches from Bartosz Golaszewski's QCE v15 series:
  - crypto: qce - keep the device resumed until the request completes
  - crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

The eight patches apply after those prerequisites. The public v15
split patch already accounts for the upstream ahash mapping changes,
so the complete series applies without a local rebase resolution.
The base information lists the IDs of the published prerequisites.

Patches 1 and 3 also change the BAM DMAengine driver. Coordination with
the DMAengine maintainers is needed when applying the series.

Changes in v2
-------------

- Add the SM8850 revision 2 4 KiB BAM descriptor FIFO configuration,
  including ring accounting, wraparound and partial-batch interrupts.
- Add idle BAM pipe initialization without advertising descriptors,
  then configure Crypto6 before issuing skcipher, hash and AEAD data
  DMA. Retain the existing ordering for Crypto5.
- Add a shared mapped-prefix helper using sg_split(). In-place input
  excludes output-only bytes even when mapping merges the payload and
  result or the input boundary falls within a mapped segment.
- Set CRYPTO_ALG_ALLOCATES_MEMORY for ahash request-path allocations,
  addressing the Sashiko review comment on v1.
- Bound zero-AAD in-place CCM decrypt input and reject nonpositive SG
  counts, addressing the other missing case identified in that review.
- Retain the latest upstream mapped-SG accounting and RX cancellation
  on descriptor-preparation failure when rebasing the original fixes.
- Add verified Fixes tags to the original four corrections and use
  wenjia.zhang@oss.qualcomm.com as the author address.

v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

The pre-existing negative destination SG errno inversion noticed during
v1 review is handled by the separate patch titled:
  crypto: qce: Preserve negative destination SG errors
It applies directly to linux-next and is not a prerequisite here.
https://lore.kernel.org/all/20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com/

Testing
-------

- Tested on Kaanapali MTP, SM8850 revision 2.0. The device could boot up successfully
  and all eight actual qcrypto algorithm objects report selftest=passed:
  CBC-AES, CTR-AES, XTS-AES, SHA256, HMAC-SHA256, authenc(HMAC-SHA256,CBC-AES),
  CCM-AES and RFC4309-CCM-AES.
- Full crypto selftests were enabled with notests=N, noslowtests=N
  and fuzz_iterations=100. QCOM_SOCINFO was built in and available
  before QCE probe; aes_sw_max_len was 512.
- The hardware results above were obtained with the next-20261208 and v14. After
  updating the prerequisites to public v15, all C sources and effective configuration
  values remain unchanged. The v15 candidate also builds successfully with W=1.
- The local patches pass checkpatch --strict. Sparse is
  unavailable on the build host. No DT bindings are changed.

OpenAI Codex assisted with diagnosis, implementation, rebase review and
message preparation. The prompts asked it to investigate QCE selftest
stalls, address v1 feedback and retain the tested functional changes.
Hardware testing was performed by the submitter.

---
Wenjia Zhang (8):
      crypto: qce: Limit SM8850 revision 2 BAM FIFOs to 4 KiB
      crypto: qce: Bound hash input DMA to the current segment
      dmaengine: qcom: bam: Initialize idle pipes from slave config
      crypto: qce: Configure Crypto6 before issuing data DMA
      crypto: qce: Derive input prefixes from shared DMA mappings
      crypto: qce: Bound AEAD input DMA to the programmed segment
      crypto: qce: Size CCM decrypt output DMA for the tag length
      crypto: qce: Bound skcipher input DMA to cryptlen

 drivers/crypto/Kconfig           |   1 +
 drivers/crypto/qce/aead.c        | 183 +++++++++++++++++++++++++++++----------
 drivers/crypto/qce/aead.h        |   1 +
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/core.c        |   7 +-
 drivers/crypto/qce/core.h        |   2 +
 drivers/crypto/qce/dma.c         |  93 +++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   3 +
 drivers/crypto/qce/sha.c         |  89 +++++++++++++++----
 drivers/crypto/qce/sha.h         |   5 +-
 drivers/crypto/qce/skcipher.c    |  72 +++++++++++++--
 drivers/dma/qcom/bam_dma.c       | 143 +++++++++++++++++++++++++-----
 include/linux/dma/qcom_bam_dma.h |  20 +++++
 13 files changed, 525 insertions(+), 99 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

