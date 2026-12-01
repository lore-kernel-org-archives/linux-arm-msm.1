Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140616;
	b=J8m/QGv21qWkPVa65EqhWyNv1zOfo5/wnKEgMCaSCND5byGTytXeLuXaqC7pUoNZ4/81
	 Tie6tIxpgTvI0RwUR1CScBhlxcE4fnm21ZL76iF+2q9P62ZjFvWkoqZJsxFfJoU12cGOf
	 xCGH8LJOvpaZ3MKx2GG7ZxVP0fZ2a2/WST8rVRmOLfPvX5soaRsAPrmRDoGXBwEKTq6Hs
	 2nXjAEqvgecBk7UP4Kly0RVpmtGL9jaEKYfFiFu/quaDaRCKxuu/Z2P0k+wBPsFF6zYWw
	 xR1LUxpNwBOrltZZcfNbNaAu5DK4tEzuvYgTZKUxfOiG9bMCa2L6Nhc6vb5sST73T4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
	b=hTLz9I0IKMWAkEpzGsTHeDs6yI8M/oHuHJZXXhrHAZOAYtQryYwgdr8QlxBDxS6ahi8z
	 r97EXDyiQy9Pbgv1m8lwq5YbflZxP00RDV52lDWi+FqY3Xsg4/mBPdk+BMFDIXZlmcxY2
	 2DM4aq+3c+gg0F91Cp+fj6Vi/InUHcbuwh6sUAvaXXPDCyIhNWR50zyp0JGA8gcLxEawv
	 3a+66UoebdpTcMvlwYMDdK/tuS1/b3RhnyOj5WHa/UHVk4fsid7QREFpsQF7FaE7/UvWA
	 xqaBwMbT2QooxYIXiEDH3Gxi456+UGMU1C59po80ceZSQe5u/ZONlGY7uNWOOt/kp4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyOvrIru;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ4unX0Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754B4606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyOvrIru;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ4unX0Y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7aNu283961
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:56:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Fv33X9BdN4wMlIycWQgoPS
	UAibjsITdasjB8iHqtYGo=; b=HyOvrIru846e6TPLWX3va8uWfUgoaqltwY1yss
	8kO4DoAMZRu0vMGqbRZfBTF19MfvePsVMbKMVxFK5YxetTYhLL/ER3fD6QlQOUI2
	nlgyb2Lq7ZXPvI2mnpUEPGei0opwdxzQ9WCCzvKEIcQmCndBG8jzefYSRg1xDJuY
	IdpjqMNDwF6f79ooPyqocOTRv6+9+5X5ZmBgQKI9hAkbrsqSzRASN3M2h4J0Yoaz
	UIiDXgb2wKxOc8dxX4T0kiNsQUq9QJ8thIiMZ+c37xjBwj71lgLBaclkVmJPwqSo
	frm9qjrRcsXcgJnB6DCfZLfVKqXC2cdiZYfe6gUuCbBHjvNw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1x35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:56:54 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso17636567eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140614; x=1796745414; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
        b=FJ4unX0YAO4QIcUL364g+SqWslVwtO+KszCUi9n2Tv+5wfhkjI5YEkZUIpn1I78fWH
         1SmOUOwWhZxg9DeGSMBMpffpEGAxYrlBjqpxp3vqw3jG+qv+mQM15GyOGX4JjEO9mWIN
         HFe+3qFuO9Hk3fFkN6J+CpVZP6h+3Jn/Z0Xh15fxSwUDACHtQQS1hDigI6uNvJJ1Ju+H
         yRe6onktavwNX6Pc+iBqRaaVd8H32FlynqCHTP8HyHlcAk/s5HC2Bb4AQDbMfhTGqSrC
         6ITnr51MnhNxtirakq3nrroXx/+LLAJapIPIyrt/Lz5CB9J7InRTfYYLZi1nIxW80+pF
         r0tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140614; x=1796745414;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
        b=Pw28/A+BGGUnc3ofrixMJKIXBqy9z4Q6BXppWEx7Gn1e1pOxRXbBuOGzkLiOkHWqgb
         B3Wf5Ed8rxoEqXo8/JSfTo3K8P2w35KAdRs1ZZG4IIU6kbiXgtRR2a0Cimbne/mPOBjg
         4+zeNySGaujNfFZxEE2vpBNMFOypfGb4LRd3/G+yrWM9/t8Dr/p+QtN0F2LaXXK3AOhy
         OGoi6gIRfr7KIJZdfC+7PRtTB7OwyfmM7vaeakckztA7qlsVhmVsVXGOpsvFvwIgZI4b
         hXAeAT10Xm9pKVpmYelUMyk+fZAfu9jLRgUQ3vTRD5bMfm4CImJkynfjnvpHBfLoGsoE
         8VLQ==
X-Forwarded-Encrypted: i=1; AL+hErHUim9yLNuTSe+MaGqgcwW/uHHJz4RZcnPyisep8r8Zq6ZLlppAzZ8K8jh3UNCAjvAwEZqJgNOts6F6geyd@vger.kernel.org
X-Gm-Message-State: APuU4Z+g6FykA7g8fPbqkan9QvTl8/vE64gAkuEjWfwo/RlLwXcAMw+Y
	xVDbe3Ml+CbY3Y+PaKwO9eByguMkZt0XbmH3Fw1OihZgbyggJKQPB5IXPhZgxAIxtvR0dafQpxy
	qzRCD28ukBm9Pa7zD9TEDWhPtKLayoGTUaqZVmmjMz2dwHQTHfJx0im+B/H6sGmXI62J6
X-Gm-Gg: AZFdTZfj4owhCROOiiJn/d5d+Fqjjbc9sXkklUfWkqrjK8sQ6ACGFZ93y+swVPh9i3c
	HHpL4OhuOAY/vJXKFt1vn9MzioY7k97XChYMOtNvNoxN+iS0SxcqBJuL7GXPEkbgtDxAYirbWVo
	n385NcI+pEiA78yk7WfJdITlZRXNbxhvYpC7JZAZKFexym3r9Smw8p74SK929Egu8FJNRK8fJ2u
	BzJmHhQXqOm7iVrosu+zDBKMNVrfm0TxR1+tXAVAiBeTdu3KL4wm5x4wKELbYZ27Gb9GN93IZr2
	C2gOtTAd1E/L8r2ERJy0LLGxKfqzxPaBs0FFHYITxE0UHNAUoTNmDVZagooiJHhUA9N0C7wb4u7
	eONSlBBHGEUk5NomY2jqL0zNIMGaX3+s2HuUMpj8wRb7ILhJxhNOJEX/BYiaanx1qanLAP6lQpD
	AS+sL2
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr35002455c88.32.1796140613410;
        Tue, 01 Dec 2026 07:56:53 -0800 (PST)
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr35002415c88.32.1796140612440;
        Tue, 01 Dec 2026 07:56:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm140940656c88.9.2026.12.01.07.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:56:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:26:33 +0530
Subject: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override and
 prot masking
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
Message-Id: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADDuDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3bK0zPz4vPy8+OT8jNSi1LwSXfPEFNNES0sDixTDVCWgvoKi1LT
 MCrCZ0UpBbs5KsRDB4tKkrNTkEpBpSrW1AAtunid6AAAA
X-Change-ID: 20261201-vfio_non_coherent-7ad5a9908d1e
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140609; l=13573;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=QVfKl5aeDGGdY/KNrrrfIbHy8GAxMEfzvbpiqvdUY3g=;
 b=fbEGMOxYzvnSmJC3Cr88Jzp2rbAIWNqbUWs5iduOuFIjxO13DjCcDhHZkOcuJSjZ1WjtUuNQX
 h/vZjedFxbXCgOP35nRLQq/ctlwtOOa8dcxifDi4oAJgAS5W45gwVy1
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: RCT_g_SA_QfYsKn6_YKijfyE48QfhVg-
X-Proofpoint-GUID: RCT_g_SA_QfYsKn6_YKijfyE48QfhVg-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX+GgLewUBiCHP
 yLXOgaMjnz7U8Tjo+ORTLBTtB1iStEwKpCYG1cpSLnTfdWUhLoVVT8SxnPmiOXd27630cXgv30u
 9nDELkzmulu804H7YkRCdzAE4n/mRS4p5zRH+nxiJT2o69Ei0ACtKlfFvP0cjiGsjXSrM965x62
 LXSneHezRkjhl7OCeHGSKNHkefWHY3w6Fdl+2BXJ6tvOjsHKr1TgUYI4aEKQKlRVscp+6UACLd/
 AuuePhEbmSCxTDaRAu19KewVDE+SX1jVH92cQulCgokD+1HMFicVufBzgU6vtcD0Nzh5miwS2ba
 03+xMuRhhNjS7gZKx/pifK1Qsv/I1T5WhWeQmhmwLVkj3XM6dF1gfN6ubzhurJ7EDzSExXOOAjK
 /8pqjsm9rRoj0lCr2Q7iFnMvm4y/jpCEwGVBVYrX8QT3dt9TIGZ1h5/VyE+a84FY61LPkw5EWCX
 1MNcp9GN+LdSLt4a2fQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX9PhkAh5PtW/8
 gZz7Es386T3DBwplWtMXYdNUaVLLs/qQQ7rW6NAJwVK5Mc95aPFdhP+Z8AOcZYD0MlTo3W/co7c
 rs9CazVwJPMKeNy+WfEdq3R2LUwnUAs=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0eee46 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8rWy6zfcAAAA:8
 a=mzfiGyNUOvXjAaVSeYIA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=YjdVzJdQTyZRADMV7wFX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

An SMMU can expose non-coherent translation interfaces while cache
coherency is managed outside the IOMMU driver. Such instances do not set
ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.

iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
interconnect, io-pgtable translates this into Normal WB-RA-WA,
Inner-Shareable attributes that request snoops the interconnect cannot
provide.

Add implementation hooks for overriding capability queries and masking
unsupported protection flags. Apply the protection mask only when
ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
for coherent instances.

Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
non-coherent instances. Export arm_smmu_capable() for use as the default
fallback.

Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
On QCOM devices that are not DMA-coherent: the interconnect between 
the device and memory does not keep CPU caches and device-visible memory
consistent. Such a device can still support valid IOMMU translation
and isolation, but the current VFIO/iommufd capability check requires
IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
fail to bind. This is not specific to any one userspace framework;
any userspace driver capable of performing the required cache
maintenance faces the same restriction.

                  USERSPACE  (setup, one-time)
    +---------------------------------------------------+
    |              Userspace device driver              |
    +---------------------------------------------------+
        Discover / request              Request DMA
        non-coherent mode                mapping
             |                              |
             +--------------+   +-----------+
                            |   |
                   ioctl(VFIO / iommufd)
  -------------------------|----- USER / KERNEL --------
                            v
      +-------------------------------------------------+
      | VFIO / iommufd device binding                   |
      |  - authorize userspace-managed coherency (*)    |
      |  - pin pages, build DMA mapping                 |
      +-------------------------------------------------+
                            |
                 Programs translation and
                 access permissions
                            v
                      +--------------+
                      |     SMMU     |
                      |  IOVA -> PA  |
                      +--------------+

      (*) Only required when the device is not DMA-coherent;
          coherent devices bind without this step.

              USERSPACE  (steady state, per operation)
    +---------------------------------------------------+
    |              Userspace device driver              |
    +---------------------------------------------------+
        CPU load/store +              (DMA proceeds using
        DC CVAC / DC CIVAC             the mapping built
        - no further ioctl             above)
             |                              |
             v                              v
      +----------------+          +----------------------+
      |  CPU / CPU     |          |  Device -> SMMU ->   |
      |  cache         |          |  memory (translated  |
      |                |          |  DMA access)         |
      +-------+--------+          +----------+-----------+
              |                              |
              +---------------+--------------+
                              |
                              v
                  +-------------------------+
                  |  Memory / interconnect  |
                  +-------------------------+

Where coherency needs to be applied:

 - Before the device reads CPU-written data (including descriptor
   fields), the CPU must clean those cache lines, ordered ahead of
   publishing ownership (e.g. before a doorbell write).
 - Before the CPU reads device-written data or status/descriptor
   updates, it must invalidate its stale cache lines over that
   region.
 - Cache-line-shared objects cannot be blindly cleaned or
   invalidated while a neighbor on the same line is device-owned.

How coherent DMA handles this inherently:

A DMA-coherent device sits on an interconnect that snoops CPU caches,
so hardware keeps the CPU-cache and device-visible views consistent
without software cache maintenance. "dma-coherent" in firmware
describes this hardware property; it does not create it, and
declaring it on hardware that lacks it suppresses required
maintenance and causes stale reads. Coherent DMA still needs memory
barriers around ownership handoff - only the cache clean/invalidate
step becomes unnecessary.

IOMMU_CACHE is a separate, page-table-level attribute: it tells the
IOMMU what memory type and shareability to encode in a mapping, not
whether the device's DMA is cache-coherent. It must not be set on an
interconnect that cannot honor those attributes, regardless of
whether the device is DMA-coherent.

Existing alternatives fall short of a native, isolated userspace
driver:

 - AF_XDP: DMA sync stays in the kernel driver path; no native
   userspace driver with direct device access.
 - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
   IOVA mapping and isolation ABI.
 - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
   IOMMU isolation or rely on an unsuitable production ABI:
   (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/kpage_ncache)

VFIO/iommufd is not merely a conduit to the SMMU. It is the only
kernel mechanism giving userspace an isolated, pinned DMA mapping,
it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
today, and it sets the IOMMU page-table memory-type attributes for
the mapping - a kernel-only operation independent of what userspace
later does for its own cache lines. Any per-device opt-in
authorization has to live in VFIO/iommufd's binding lifecycle for
the same reason: it is the only place that decides whether the
device is exposed to userspace at all.

This proposal -
1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
   device DMA coherency.
2. Targets the VFIO/iommufd binding check, which requires
   cache-coherent DMA operation even for a device that supports valid
   translated, isolated DMA. Removing the check alone is insufficient,
   since the kernel must still mask mapping attributes (such as
   IOMMU_CACHE) that the interconnect cannot honor.
3. Needs a handshake so the kernel confirms and authorizes userspace
   coherency handling per device, instead of silently assuming
   coherence.

The attached patch implements only the SMMU side of point 2 above:
the capability override and IOMMU_CACHE masking. It does not
implement the opt-in handshake of point 3, or any userspace-side
cache maintenance (the CPU/cache path shown above) - that remains the
userspace driver's responsibility once authorized, as illustrated
by the examples below. This RFC is asking for direction on that
handshake before it is written.

We are seeking feedback on an explicit, per-device opt-in model:
1. No change for devices/drivers using coherent DMA.
2. VFIO/iommufd exposes whether a device needs userspace-managed
   coherency.
3. Userspace explicitly requests and is authorized for that mode
   before binding.
4. Without authorization, today's behavior and failure mode are
   unchanged.
5. Once authorized, the userspace driver owns all DMA-buffer and
   descriptor cache maintenance for that device.

Two examples of the userspace-side mechanism (neither implements
this opt-in contract, and this RFC is not DPDK-specific):
 - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
   under review:
   https://lore.kernel.org/all/20261114145539.2470711-1-pkiran@qti.qualcomm.com/
 - enetfec (DPDK + UIO) cache maintenance:
   https://mails.dpdk.org/archives/dev/2025-October/325443.html

To conclude, the intended outcome is not a general coherency bypass.
It is a narrowly scoped, explicit, per-device contract that preserves
IOMMU translation and isolation while allowing an authorized userspace
driver to manage DMA-buffer coherency on hardware that cannot provide
coherent DMA transactions.
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
 3 files changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..264f554ea7d3 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+static bool qcom_smmu_500_capable(struct device *dev, enum iommu_cap cap)
+{
+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
+
+	switch (cap) {
+	case IOMMU_CAP_CACHE_COHERENCY:
+		if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
+			return true;
+		fallthrough;
+	default:
+		return arm_smmu_capable_default(dev, cap);
+	}
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -623,6 +637,8 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
 	.reset = arm_mmu500_reset,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.capable = qcom_smmu_500_capable,
+	.prot_mask = IOMMU_CACHE,
 #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
 	.context_fault = qcom_smmu_context_fault,
 	.context_fault_needs_threaded_irq = true,
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 798ab2ed5369..324a9e729112 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 	if (!ops)
 		return -ENODEV;
 
+	/* Non-coherent walkers cannot safely use cacheable page-table attributes. */
+	if (smmu->impl && smmu->impl->prot_mask &&
+	    !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
+		prot &= ~smmu->impl->prot_mask;
+
 	arm_smmu_rpm_get(smmu);
 	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
@@ -1394,7 +1399,7 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	return ops->iova_to_phys(ops, iova);
 }
 
-static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
 {
 	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
 
@@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
 	}
 }
 
+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
+{
+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
+
+	if (cfg->smmu->impl && cfg->smmu->impl->capable)
+		return cfg->smmu->impl->capable(dev, cap);
+
+	return arm_smmu_capable_default(dev, cap);
+}
+EXPORT_SYMBOL_GPL(arm_smmu_capable);
+
 static
 struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle *fwnode)
 {
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index 26d2e33cd328..edeb08fb33cf 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -455,8 +455,32 @@ struct arm_smmu_impl {
 	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
 	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
 	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
+	/**
+	 * @capable: Per-implementation override for iommu_cap queries.
+	 *
+	 * When set, arm_smmu_capable() calls this hook instead of the
+	 * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
+	 * hook receives the full arm_smmu_master_cfg so it can inspect
+	 * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
+	 * whether to override or delegate back to arm_smmu_capable().
+	 */
+	bool (*capable)(struct device *dev, enum iommu_cap cap);
+	/**
+	 * @prot_mask: IOMMU_* protection bits to clear in
+	 * arm_smmu_map_pages() before the flags reach io-pgtable.
+	 *
+	 * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
+	 * SMMU instance, so coherent platforms that share the same impl
+	 * are not affected. Non-coherent instances set IOMMU_CACHE here
+	 * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
+	 * attributes on an interconnect that cannot honour them.
+	 */
+	int prot_mask;
 };
 
+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
+
 #define INVALID_SMENDX			-1
 #define cfg_smendx(cfg, fw, i) \
 	(i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-vfio_non_coherent-7ad5a9908d1e

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

