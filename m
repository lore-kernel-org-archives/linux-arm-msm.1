Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172909;
	b=wxTz8YQqk+eYwk971cDR0U9OVFpIzlHYm5F8EsPp7/qwBgoSotEQy6/nCF7hk0cf4PFf
	 3NB6xzjWtiznhBLugEIp4Fp6YlD9PT/bB/f9e/YafLdnlNNk7PumH0JWSe3i/e8TQoj9P
	 Z5DwShFb+hK1rHq0N7NdoNIDbr6LH7Mslkxh6ub26tVOpIExueSX/YSBIbxsB5wYwmDn+
	 6mgBuEGWDxfkCEnaPk7tGjYR97EKllHEvb/ygx++u3nXtGbXZ69YZwIgJugZ/cDWqAt/R
	 QF9NZFA6+g2wnm9SSWV1Ka9ANsXjpFDCWlD1pp/2EB14Zwbqr/qBKKtEh8cgwbh7T6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7P2LOoaPqCRsHTcnBChvdK7hDrMx1I9PKX2xdei4LT8=;
	b=0jaCPy29qc9JQAjP2b3JtdKPRKVB7ybl6+lUtRjYP1ZlOylZzLHWwNOb7mCGS96CbTQA
	 26pPIt7GP/ZjnpNEV7+6+xrEppqTDbKlkN9G6b6/dm151qkUAK3XrII7koqXUiF4DivF5
	 AYjktTFMpzTDeyUYoE/1wLKacVnm0DSECozvVfLP1Bw1Q7DR+b5eDz/Mh9QSitsDivQ+Y
	 x2NNpPy/oA8Ux8+SaO33W54PP/1PM1Vtb/9f6c5zpyl4pC/t1l3j6LQ0UH0apUzJwc+rb
	 uiOT0KGPsApSSpFN7qOuDK6XC0FeE3//1sc4fW/ADs78HqWQOjMYUJPm3CDT80qlCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URF8iqrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7rdSOLY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F39606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F39606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URF8iqrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7rdSOLY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbdHJ2777559
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7P2LOoaPqCRsHTcnBChvdK
	7hDrMx1I9PKX2xdei4LT8=; b=URF8iqrYARUQ4jg6Lf9TwLF0diyoJO1yadWwvl
	gO9nxKd5rKIHZLxRQDRydNYNfqe7NJQuYp+J97Gb4fwzhd+d1Yg4Jt56zjfheVAE
	rv0LvgOU3PnfB/BLm5r50Pa9fRFMqj8cJZX3uCnHWV0XMJLHSe07mSiUxQrF4a6n
	xSeGzIAzj5WNRQnUAsorpqj69Vtf4v8iaLEBLfvRs/v9/9rLRg0w6+WJOdi4k1Ur
	jAKPuFRMmwNU/N7nvXhqJchqUM0Muer+bTkWdpMHcLhfiMJrdmiqb4bumruKGVLw
	ujbCitou3jWeKTqidNhBb2cO7eo2NkcR4MxTV8Dn/Adxri6A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqtu6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:41:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so3573665eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172907; x=1797777707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7P2LOoaPqCRsHTcnBChvdK7hDrMx1I9PKX2xdei4LT8=;
        b=U7rdSOLY99z2dHQnmM5G0hmY8jmwb+mOzhx9INLymjF/Qtl7TEdmELdG9UunGi/7a6
         rvUZgY578dB/WningTqQbCi4fWFodNoyoiqjyQm2U4BTh3HtoLXqo3I4uQH9jtIy5QgY
         8fYtlD8e7njSUp3hYbVpncsils+MGnafSCwL2DSDWFcZUCLWiTMOfl3ureOwrpkF7Xfo
         R0iGQ9jnXbAnm79OCS9ELc6+qQaQ9s84ktJV/kbabAzg7argsuKNiAsWK1nslMBrVOEU
         /yilB3QwPHWWzEkFsNUt93KVAfaQvWTG9OLyP0Bg4i027uLe/aTsQ9XpsrqNy83cSYaW
         XErg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172907; x=1797777707;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7P2LOoaPqCRsHTcnBChvdK7hDrMx1I9PKX2xdei4LT8=;
        b=NAePHzF92GjD87pqpXU5jiZvp0bg+quyg9shwM8+F6HbSbMpi8Oj+YWEv9oe8DtB9M
         JUtlDa6LWqH3F2RFQmFa3aOS6XlPpDulkrAEbJCYx6YflpSOg68yQ5CpoCnbQUygXxC+
         jWf6QIHPh2LCf+s0ynL7I/6MK0mMw2AVBYlAwl+dJjW2rA/CFHwr9X/OSLe5k3Qrf4ix
         e9hv0pP1SgXdVwRi8JNp6JL/FH7GnIMZzN0Z9klnuTG0mhZBzHNQaFBGDaYXX1uwDDlC
         VWapT7A05uIFomK0JDXIdz4dpVuC7sIosD4yjfmvXL7HqwQ9mzE9mzRPrG01mg+s0eSu
         QzCQ==
X-Forwarded-Encrypted: i=1; AL+hErEajOPH9QQOXvWlDmn5lyVhGqDlA6Zi+XJ8WRi97ff8aNjuwjV1zwzKOT74hz038EEEmmPp+yOdBxD5MmEx@vger.kernel.org
X-Gm-Message-State: AB4q+uEsNQe7+h2m0jBw8qrdFsc2fxkpIlSD2naEMfAxJpErBb7r9oXH
	Ykf/Po3y/0qWxPUANHiYGnIfXGz5aSpBc/Nl1pTv3CbxkddOT2pKaa4mf9hhCCbnpO9Pj6zz8iB
	A370vcBDNZ/c9tQYf5xSZG8A/QX5X7P/hugU8KREMOWg25JZaAW6c1y2DNzP1WAeobbu0
X-Gm-Gg: AZFdTZeHdni4xcVfCyREMhZc93QjMUIt/g11m9yPaihHjAdP7cEh4URINIsFuJPlGKD
	ldq/0OhrEZIDWOlSWDY9l1FDO2zpdW9LRWu2pTo9B7gZSyXsfA33SLhZcoFDByBs8pZF8MVIzCB
	zC0lzbntcclmf051rFQBkFQlXP3OBpWtrSl/uoOTbDP/0YvyvkVDcPmsAV3gpZLbOBiKE6p2lfb
	GoB7YwFIe+OG98FgHiK0XlL+nmJXakel1sB4iQG8No7AcMb/StcGgLNNOeT/MfULMTV4QYcscRr
	LjCC2pWnxO3WJvGWqbcC+aN5imlA0ajRXINK/QvWOWZNFP64k1PcpNzzdCUzFJxenojEjcpvS7a
	qGXpLEm0m8Xhaa2mvU7ThFC17IHlgcuzusoYprjedMLga0c9+uugnlVu2Hwk0bsyB6dO6IUstHk
	zzpFdPa072a2Y6bo1kb3F8QHj1YqRwUugwNGXwRIe8b0g=
X-Received: by 2002:a05:7300:238e:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389fc952f90mr4140722eec.27.1797172907233;
        Sun, 13 Dec 2026 06:41:47 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389fc952f90mr4140690eec.27.1797172906687;
        Sun, 13 Dec 2026 06:41:46 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:41:46 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
Date: Sun, 13 Dec 2026 22:41:36 +0800
Message-ID: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: om3lTsfajkJaipMd0kIl94JaokDSdnXw
X-Proofpoint-ORIG-GUID: om3lTsfajkJaipMd0kIl94JaokDSdnXw
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1eaeac cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dZbOZ2KzAAAA:8 a=cuKj73CCySDA2O7j-kgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX9luTOsofAbv1
 kkkMBHQujIxoo8Mp/SOG/9IcU+zc2RPIEWQEnNn3tZwzg99RWJtxl0PoTxRUZCXpCvPrG0lOPs+
 MSb7XuwDHEZI9odSwBVFIIwFlcjZa+k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX4ujBuLhQfazp
 qFQOx3TyzeuRliVotH3DNaRGa/xwNLUWDw5dQvvxNjTBf8Xuml4QEWV9akVTEKU99c2Nzllvsv+
 201gpRrAt+H0iqp4TlNbalYpsHip4c1fNkQEOWMN0FU4gL7dmlw7ziozKMUCtyvFSmEdPq4Mltk
 BmHX8tWpBagTYpq4K0zWEGfgRi4Cf1adRxjaAJa4mUTJIsrwepSY7/M9OIr+KVzzbUp+pT1+1vf
 NyolmFJOtuey7ZLw/vbci6uXd+/6cj/OXuqjFtn2wcZ6FZqHEf+NAmszav6SU3Q97pOUkDAWU4x
 qIEyyAwxAdtg8Nmgnk4mCSlyGfiOq9aPg05sin7XvOTcfqlicYJKIE81LRp23hSkx7R9ladQAD1
 iQP4/gV9qoPVRyCuqmrkidyeF2xzTAylYpPEwvkfwfA0AKmvzKGVJuWuMZxSk/x5Fe3LK8zOPze
 DokHxMXz8VmFWM8MR1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130057

An exported fastrpc dma-buf can be released after the fastrpc file it
was allocated from has been closed and its channel removed, e.g. when a
fastrpc daemon closes its dma-bufs in response to the remote processor
crashing. Two things the buffer depends on are gone by then:

- Patch 1 is for the fastrpc_user. The dma-buf ops dereference
  buf->fl->cctx only to strip the SID bits from the DSP address. It
  now saves the dma_alloc_coherent() handle in the buffer, so it
  doesn't need a reference on fastrpc_user, which would create a cycle
  through fl->maps.

- Patch 2 is for the compute-cb device the buffer was allocated
  against. fastrpc_rpmsg_remove() destroys it, and its IOMMU domain
  with it. The compute-cb devices are now kept for as long as the
  module is loaded.

The patches are independent. Patch 1 applies on its own and can go in
as a fix for the current cycle. Patch 2 depends on "misc: fastrpc:
iterate CB nodes manually instead of of_platform_populate" and "misc:
fastrpc: move ADSP duplicate session creation to the driver".

Patch 1 supersedes Loïc Poulain's "misc: fastrpc: fix use-after-free
of fastrpc_user in dma_buf release" [1] and Gray David's "misc:
fastrpc: hold fastrpc_user reference for exported dma_buf" [2]. Both
take a reference on fastrpc_user from the dma-buf, which leaks every
user PD that loads its shell from such a buffer, as Andrey measured [1].
Both authors agreed to go with this version.

Patch 2 fixes the compute-cb half of the crash that 5cb8f2410bee
("misc: fastrpc: drop the DSP-response reference on channel removal")
exposes, but not the ADSP restart failure Loïc Minier reported against
that commit [3], which is a separate ordering problem.

Changes in v2:
- Patch 1: add a comment for dma_addr (Ekansh), collect tags.
- Patch 2: rebase onto linux-next, where the compute-cb devices are
  created before the misc devices are registered. Invalidate the
  sessions on the probe error path instead of depopulating, and
  rename its label to err_notify. Mention the Glymur SoC resets and
  the dependencies in the commit message. Add Fixes and Cc stable,
  collect tags.

v1:
- Patch 1: https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/
- Patch 2: https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/

[1] https://lore.kernel.org/all/20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com/
[2] https://lore.kernel.org/all/tencent_4FBD978AB910B102E8FBA9CEAA49EFE25E09@qq.com/
[3] https://lore.kernel.org/all/20261127104354.8452-5-srini@kernel.org/

Shawn Guo (2):
  misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
  misc: fastrpc: Keep compute-cb devices across channel removal

 drivers/misc/fastrpc.c | 99 +++++++++++++++++++++++++-----------------
 1 file changed, 60 insertions(+), 39 deletions(-)

-- 
2.43.0

