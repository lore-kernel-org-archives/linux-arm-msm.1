Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854814;
	b=t5xQ7Lbw2kytqSj1eN1emH9Jea7q6kqHtyzZasDS7xI3v1gG2tE1fBM68CxxEsAc2Hsd
	 CpZBvvsflFVdkicGzxHTGUT0KQsh6y08L6C2C/mEPITmoyN8ErVNsE5UBmd8mTVxWmhhY
	 aiwcDAdERpMFg79XJ0vAEXWBi+RPLFNM+YmaJZ6cda9e3MmNuPjp3b35I8rtWIqriRywL
	 f84e5fORq0uiRD/ouIFlHOCdzMpwbUWPo//hEJ/dUuoXDd/ft8ibdFvoe74O0EKQVz2cs
	 KCCp/MtAiuae/UCRfCdrV3dZd0EBYD/CR8vFXyAgtd6wuIw0g74SFdX4cN0MfVsBuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
	b=u3G2JRBY54qJCnoUL7msqJowPAtos3QuDOjVStsn6dt76hyEzYtDK3PyfAE49d3e96+q
	 pcOfju66ipIztpvRgsYBkAIb5QrCb9eXMmDG0ljWUoH4IUGdVXTWof9b5vt6k6rjR6/7b
	 x1x7uN6wE9RcezyjKX8XyPRxzE40vCSy8JlrxWt4I69UJdROcZZU/wmew7Fy09nz4FlLj
	 JhUXVSFwcXP1QISlUFR8BAKAU++AxEICwLaNq6rvNZ6m0C0+qOQgRvgxzP9mZ+7irEBWT
	 Bp1X1KPckBIMAzi6OjzUyJTsM+wt1KTjHfKUK5b7AJhC1vH+oNNMTPCIJBiXknBWqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGmD5oI6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOo+7GLX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12665606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12665606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGmD5oI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOo+7GLX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhxtx435906
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=obUdHj+ulepqDsLcUjiCrI
	EQZCF25ks7MXwnHSUJ+DU=; b=bGmD5oI6p+ugvZDEJvpbw1cdMrBhBWsqnWHNPY
	/1emf+G2qyVZk42ubPvq44fDTA2MafselYC8Aqvn615rm5VHpJVEq/fGjbuh1TGv
	c5p1d4+egzMXQERdKBOHgD+T/efw+rV3xcNbeM/04Kq3/dgZm5Y/0MKoF7FbmgOR
	PRjGsZ9Q0YQkMh9HRhAFCVTJP+90Jl3XtWDbGMOG104zu31nS/0Cfbf1jvtVOoVC
	Ln77hPOnqinnN5/+L5NvLT14GapYPvYbVqiotlnWxjP8On3A5tft3WpKsrYegtk8
	11UE4NL8wVkxPPAlu83PI1mVciZDzWaqJNgAWi0XAnYHjXTw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge82bj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:06:52 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so35551a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854812; x=1798459612; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
        b=OOo+7GLXICUeM2EKX1l8SUt/6YdfVKpashvrYYKoQIFEXaBay7VNqIeHqHTO9lN3kB
         LfROpix3aOO4Jht+lZb4pz/TzJo7loji6sIKHZDv+OnzUc288OfGjryDJU2UH3eAFf1D
         Vk1SYmWy1kK4AfKLBjVDIZU0apKQWNZpuEQe1aQqph9GMbf7cOCOm8DIOc6eyRbd01c0
         0w31lBi9HDW2eLzUnx9gUJVH8rhZlx59Cj12N/YE5GOBj+hh2Jk69wNFfnIt0WYtrGrB
         1s1AOj2IARiT6ylbjEcRnQez4cUHpIV9hCdBMN4TK5OyuwmtHmoIGted0Aw8lf9jTyLz
         LPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854812; x=1798459612;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
        b=kyQHKkHa0NwSNpoO3zv5i1eqQdNO9e4Jh9koQ7JebYiOANsDlgHBmdoJsewYZNwKw7
         No6iNbFN/oI2kGdvDw1E9zT8fLJzs+TQ7qTuHXj6DQGLP/IEwdcwbmIqWMjxU5J/BpNY
         8lw/CTJTWIH297vRkKmyih70B6TC3amPmCyLSIWLRrVl0seDafMdRnyjBXG9RGWDAkmE
         EyqNiDmAAsGNAwgboY3L1LoBI2wg1uysreHpijiaypVP5V+AfDtjAajVzFQw19F4Q5z5
         2rPJu/RGpND1ha9QAhZa2Dky1sRxXC3pG+tLsGArFXi1NIdW4isPlGxskG+rK1YvmJHy
         P3tA==
X-Forwarded-Encrypted: i=1; AL+hErFIyaoj2s/LgRdSwHr4lcyM+S0xv8q9nmcd+IRluixx9QrNGiBDoomp/ojb0mQy2zptSJdtUH/C3ZOkMzyj@vger.kernel.org
X-Gm-Message-State: AB4q+uFkXIw0QOo9AJ1p1mvG7fMq7VHuW9SHlvutvyliFnY9r1Fb+yqo
	eEXIoFn7bJcEOtlKJXg5uzJyAbEaoAlLXZSKZ8JXtlu3NRDlGEzJOdkTfmBLYdz6wCnmySPFgI8
	lZQPhFNKfTqnlT4srCWKIjYryJa8Kp9radILoBRPTRqn+WIg3o2DE5aqkAoXBGuSoRi1Q
X-Gm-Gg: AZFdTZcoi2HckoFPM12qXZ6i3aYsS1kSrknWospmcoW6D2mP6DZcBAHq24BRTPRSu5a
	tFZMPq9IpilLejStWBbZJpFDr+EL3vuG/b/LlUqy+eaead0qN6e1JqDiYYJdRWhGRdETNfr9aip
	ORAfbDL1RCc2XaWwxEb9+uRbMiv9F2MmYA6AztgXyTcYSH8+4xq3L10gdXZJ6iz7uUYva0L5vcc
	hKVR8AwCJ25KtPQsHfP6NT4+uT3SHvziLlChX7E7MtEpfa/lJqt6SJrD69dJLewCEc3ccw78wcJ
	28DoD7B6gn47+H+d9tRIhtqmowgrUFEv/M9KGqr9GGUI138xb+7Q8iNlmr2/5xzYGWpLFk9CRbz
	MhpbwsJaNNpnI/NxcxZnGMmCoDpjo7XZMXXSOxTonQKGp2d/fLCGQqmzBt355b08c7u6BJ+pK3A
	atHM/j+fYcrEp8QD3nzFiK9IA+drJ/RsY4tkV02RKEPGqZLPcL6dO5bW16
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr50551905ad.15.1797854811723;
        Mon, 21 Dec 2026 04:06:51 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr50551725ad.15.1797854811057;
        Mon, 21 Dec 2026 04:06:51 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:06:50 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v4 0/9] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Mon, 21 Dec 2026 20:06:25 +0800
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEIWKWsC/5XQwW7DIAwG4Fepch6dMQRCT3uPaQcwZom0Nm1Io
 05V330kraZO2qTugmSEP/z7XGUeOs7VZnWuBp663PW7UuinVUWt372z6GKpKwQ0EkEK6iOfxIF
 YxK0XoT/uYhbHfR4H9lvx/Szo2rgarCVDVcH2A6futHz0+lbq4DOLMPgdtTO/qM+zmvkjjZxHU
 ToGPmQxqZsq9Q0q18cy6HjVrhT12203blbBseEatanJGStDAjBKatDSu9SkWKO1yQW5UH6ktuT
 brKzyaBE1JQxaM/iIAb2HJhFgQqe8Sg1H/tmltIvOBXJEVlMTfG3BAUBKmKKCWOKDjjJUc+C2y
 2M/fC6LnuQy+H93OkkBgmQdQZb1BuKXPuf14eg/5vTrciw/TXinS3hYx6IDKMlGeVf4P3R1r9c
 P66roKXipGxNDwt/0y+XyBaoV8UeQAgAA
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854805; l=6869;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=P/Sq88suqrJyxOz2PLHWpGqmirgEFedVe5c5Hk5FO3M=;
 b=iReEYMq6gPEuXGFIsfKe6EKVXA3YXeGuKw3tlycNRX39ZLwVZtX5yjc0rIwXzGIXNAiXQZtYX
 RaUTvo9GKEmDxyFMcy8XVrzI3YN9OKD8RbnjKEtrhi/G6T56Mg3sZXz
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: uWPb1Wa5t_9X9hmwuFqfCRGSPnT2jm3e
X-Proofpoint-GUID: uWPb1Wa5t_9X9hmwuFqfCRGSPnT2jm3e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX30AVtOdwBacC
 AnfcDspmI78HIp9KRIQhMo7ojwbQuvBmVy+O+4Kj33RqyJc7S6MnALb+MvPkfqZWK/Ryh2Xe6vZ
 KWUBB4jijclYGnVNDM+xHqk1WiJBXGssnZZ33hUCWihMsL2/OeTH/eqz5fK9SYnJKC1oGREnB+G
 2qTOMtDqOhG5BO3ySUdNqUTsPdbgwdsL7wIiZqobF1aIczgSafh8w3l9gpAJsfNzAoR58b2JsHd
 RsQ2/gjYzsTC+qrgrlkiF/GK12W/Swiy1jTTClbqOteOt4Wt/HjWQBkajrlSI48E0enfgloJhJs
 FikEYgutEXBNls0qDiqBRL8xgwIKAfJSLr5MBOT/COO/3aWM51raBfCq/WqxYUjjVA0IyG3eUiM
 60i9gtM+gUUMZUigMPwY0o+AbE9bC9w7uOUW3icATAQ2kNR6IXW0mm8BvT607pUkLi8kydlFc/G
 o3OhvLdRIXUcBdRgxeg==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b29165c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0cm6VicBle2W8RttxugA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX55SfQAmK9kTH
 F09j/gKmXbAsIztAw+8Sq436c1Qb+zFnmoS8uIXGPSs3jQm57ATY24VKnZVJzJwE2+UpH1pGMoA
 k8loeOwP9ClOtwbqLpzS6XR7VdMHFlU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

QCE can send more bytes to BAM than the programmed input segment consumes,
or request more CCM decrypt output than the engine produces. QCE 6.0.0
also needs 4 KiB descriptor FIFOs and initialized pipes before the crypto
configuration and BAM data event.

This revision retains the nine fixes from v3 and addresses the new review
comments. The complete v4 candidate also passes all eight automatic full QCE
selftests on Kaanapali MTP.

Base and prerequisites
----------------------

Base: next-20261211, b9e6e52465c9671bf006314041a9f8fd5277f9b1.
Keep the tested base unchanged to isolate the review-driven changes.

Apply these two patches from Bartosz Golaszewski's QCE v15 series first:
  crypto: qce - keep the device resumed until the request completes
  crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

Their parent-removal lifetime review remains in the prerequisite thread.

Changes in v4
-------------

- Rewrite the FIFO description around the hardware limit and failure.
- Validate the BAM direction and publish the descriptor in one critical
  section using vchan_tx_prep_locked(). Remove post-publication access
  and the second lock acquisition. Reset paused with the hardware pipe.
- Explain the peripheral-only slave-configuration contract in the
  permanent BAM commit description, including FIFO-only requests.
- Flush QCE writes through the read-only version register before issuing
  Crypto6 data DMA. This series retains the existing Crypto5 ordering.
- Keep active ahash input in reqctx instead of modifying caller fields.
  Remove the restore_req callback and duplicated restoration code.
- Use nonblocking temporary SG allocation in the request paths instead
  of deriving sleepability from another queued request's flags.
- Borrow an exact-length AEAD source list; allocate a bounded table only
  when truncation is required. Preserve mapping and storage ownership.
- Correct the CCM isolation description at its position in the series:
  storage alignment does not change DMA lengths. The following CCM
  output-length patch supplies the direction-specific lengths.
- Add Fixes for the original unisolated CCM DMA buffer.

QCE already prepares and submits software descriptors; BAM initializes
the first pipe when issue_pending() runs. The optional initialization
configuration separates pipe enable from that data event. This still
needs coordination with the DMAengine maintainers.

Testing and limits
------------------

The candidate passed an ARM64 W=1 build of QCE, BAM and QCE core without
compiler warnings or errors. Tests of the actual helper code with mocked
kernel interfaces passed ahash update/final/digest caller preservation,
input bounds, allocation failure, AEAD borrowing and ownership, and the
Crypto5/Crypto6 start and readback sequence.

The complete v4 candidate passed all eight automatic full QCE selftests
on Kaanapali MTP (QCE 6.0.0), with notests=N, noslowtests=N,
fuzz_iterations=100 and aes_sw_max_len=512. The tested kernel was:

  7.4.0-rc6-next-20261211-qce-v4-gb9e6e52465c9-dirty

CBC, CTR and XTS AES, SHA256, HMAC-SHA256, authenc(HMAC-SHA256,CBC-AES),
CCM AES and RFC4309 CCM AES all reported selftest=passed for their QCE
drivers. Validation used automatic registration, without reloading the
driver, disabling tests or changing the software-fallback threshold.
The collector also checked the image and SoC markers and rejected QCE
selftest errors or Crypto BAM SMMU faults in the captured kernel log.

On QCS9100 Ride SX (SA8775P, QCE 5.6.3), v4 plus a local patch to
select the Crypto6 startup sequence on Crypto5 passed all eight
automatic full QCE selftests. The boot log confirmed
version=5.6.3 config_before_dma=1. The sequence enables the BAM pipes,
programs QCE, reads back the QCE version register, then issues data
DMA. This result covers the QCE 5.6.3 implementation on that board.

The v3 series also passed QCE selftests on Hawi.

Nonblocking SG allocation addresses the new allocation-context issue.
It does not establish that the existing mutex/runtime-PM queue path is
safe for arbitrary atomic callers. That broader dispatch contract and
the prerequisite's removal lifetime remain separate review topics.

Sparse is unavailable on the build host. No DT bindings are changed.

Previous versions
-----------------

v3:
https://lore.kernel.org/all/20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com/
v2:
https://lore.kernel.org/all/20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com/
v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

OpenAI Codex assisted with the review-driven implementation, test models
and message preparation. The requests were to address the published
comments while preserving the tested Kaanapali behavior.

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

 drivers/crypto/qce/aead.c        | 194 ++++++++++++++++++++++++++++-----------
 drivers/crypto/qce/aead.h        |   6 +-
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/common.c      |   6 +-
 drivers/crypto/qce/core.c        |  38 ++++++++
 drivers/crypto/qce/core.h        |   5 +
 drivers/crypto/qce/dma.c         | 107 ++++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   5 +
 drivers/crypto/qce/sha.c         | 114 +++++++++++++++--------
 drivers/crypto/qce/sha.h         |  13 ++-
 drivers/crypto/qce/skcipher.c    |  75 ++++++++++++---
 drivers/dma/qcom/bam_dma.c       | 158 ++++++++++++++++++++++++++-----
 drivers/dma/virt-dma.h           |  34 +++++--
 include/linux/dma/qcom_bam_dma.h |  24 +++++
 14 files changed, 632 insertions(+), 152 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

