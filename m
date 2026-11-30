Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022148;
	b=LIO7n9j90vIAt5Lt+g5AO08ssE2s3HgSo/zbCAbrBYnBOEC46uCABgB2wB2s7zavTDCd
	 GfHWzLvLmxqeO0cxm7Qxckctybg6Yc6T8aR4tzUTrH95i+jE2+p4ujl1qtUijfNsWfzaZ
	 JLM8xVjrDHjdTWey4fnxSdCJdeACeSi3oRVCUZ0+Pl8UzjK98TmrPxkpcyvqsBGo2Tnwo
	 JZbnF+hwaWsISL55flclf4m/cl+KbLIL1rYJogryAdfUpemmBACQJ72ZntnZ/LBdBjf4L
	 zPufh/s+79TaN+uZDP/d7yHtgtVh49Rjjim2cR4IDYGUHhhWYnN9kBJ6Nkqnl0nAeqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
	b=gV/wnoKoA+4by380zi7pQYf306dd44NyYXVXrfnGFuMf8l13coBsf1v1kbSbawqjq2jQ
	 t9avPMewBRXmPVJmfeCGlesGtCczLqgpfzxKqz3WarKW8vsg+zaRsPgFXzsKhy8j+aEtG
	 yR3vZnDR+e2PhEWXgor7TNRn+4IM144XtCP/uRN+Z6yMVEGjjmdoqJ5kLXsAg80v86bqu
	 j+o47exCTrgQlmlcqpcKmS6S6v85qdQru6Yd4FzWtSP8mqoYoFzaOlL2PSAn0VgTVJRPT
	 f1nw12l0v0tn8XCKyrBEG8zb56CCA8jJJVS1SY0Uc6PwXdfTnTHnSJaEjCAMXVuicYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/c4hu2l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8899606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8899606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/c4hu2l
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n2ps1639022
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:02:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=; b=SOAj51Xf8L2529I0
	asKOdLy9LwjGnjburR00R8e6cdxC7RWfj9pqzfpjEr7D0hJ1IZOQEimvlpwIVbxi
	+rnKg/d14hSBOK7VkzlZcLqSwQ7MzteZyQ2vuSpbq5qWAV+zJynTT+j0TrQuNCov
	OcM+n8vcgsIE2NWYLZOQmxO6eagKdeTVd9rSoU3D+gC0kBmjvQJKfrwCeU4SYjiE
	a6PIvlZzLIBwgIztvr6i+p+PWAqMcpOmsdjjUsGtiJPof0AA7IL8XsGQuUYXhDLq
	mgx71P+AlWwYeB++OwBry1BhJOdWAcKyTE/uxkExa3SEy2mcB9opFMP5O1f2P4T2
	TAxv1g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477g1nr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:02:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2183814a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022140; x=1796626940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=T/c4hu2lG47fVokZoQn416Rtn9afXh+q/tuZTrsyPW6gXMDdmNMxGZWOKW7VVkJAI9
         diEC+p+6ct/1DTMTXvwwUZTPF9mD/StVSjdPcOWyxhoTt8UT5ctZMulRPzXuJNIb2j8U
         01Snq5KhfWK7nU7d7SP89aldW0CYDz5O5a7ohINTiFsTXGDEil82dHE8I1ME05Q9UrY8
         u0dTh6WUSGTX0t81+bY2JxvpMv/qeXjPwCD/vCv7KjmtE0KIdiKm80aIVxxDoHrmWNkP
         sg/dDzRqQraCkwnEcMnDsi9IGKSesP66d/TvSB91H/OslpsR00DlDgYBoG/B2hbT8KiP
         pKOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022140; x=1796626940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=dZhvB6eZm6x4dKT0kImukZmQecUkFWqVzqbvQqCL+gyIabwH0ejYP+6AZLGqc2PJlF
         4tWelMsmbrIWI+2eb9Nb6tW91cPjtdG+2WiE1ohhgHc6Q3TtcDVZXd19ZENRQQBw2AnF
         BrNfUbS86DXv4u2S6uuB74nIqqB7F5GbE/326wES8vBwO/1QaGdFhI6jol4gYCgIN2bo
         fJU/+kTgha705h0JUPfILj1tB4JnTEBxIzZAleB3UHNRTofKcns93hwOLgNrXEc3TbQW
         eR1uDJv077sem4m7WQ19i/jqfOzIvfmjDNYnV4fAlqqXMb8xHiPH59mNHdo0rencGoEb
         nx5g==
X-Gm-Message-State: APuU4Z8RctSNPl8cHTYaN73lzoEQJXUGVtCwl4XL8chytoVwBkk3Y8TL
	I+9CommAbPYT3O2eo0Jo2Rzb5utorT6aNQDo3Fb1hKFYvtDzd0O6PXSW12uZSHIbkxUdLYGfyhA
	7KWfthrts9skzgkIazTAgXpEC/umhtUZJZPLYiJ6PPoCjSB/RMth24QcLTEvyoaxL2pqH2ts2vg
	Tr
X-Gm-Gg: AZFdTZeusg7LOshwiiYs9D5vv0C+o/Bj1YWDH+LBsmIPOT6A88usdIrtCab/7AH8xvg
	NWgxTDuboF9tCVogs2jTjZEd+XfQdFNta7btfvA5ei4bKrqMRIChqLx3D03+0J2mQCyeuG5Hmgk
	7ZiA6EMp5fpx5aU4IrQmwVq0C61ljba9TBGoH3nTufWBu3iChtYwDIU/A622YKGe5vARZsenbLa
	7vIcK/hiyTCna0/ASWJJP2XxjESHPAXLc5/fpr/gk/pflIaENNsLPxPHZdZMzMWJUoEkOID+W3A
	tayy6Mzc5o1gIhCw1EFZyHYxSIdbohTKxbTgZzOJfz5l+hz8/rz5DZLrgEE5K0P4GwF6qJZUYHi
	B6l6eQdrtTqn1bf6Ohx5YbVwPiVKflJU45jsCYbV+YzG5w3ETsDSw2Lfs9vAnSRG4/KKIdLbSgh
	5pHoXf
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115717a91.44.1796022139763;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115674a91.44.1796022139263;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm38099679a91.0.2026.11.29.23.02.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:02:18 -0800 (PST)
Message-ID: <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:32:14 +0530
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
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jens Wiklander <jenswi@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: H9m5J9AjwtpWK0RBSHCkZvS1SQuyWdYM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfXzsHxY7h6zy4L
 2iOb1hsJ79GV3+A776LG4HunDPUrfXtslz5yxDMHT7xk8JhZ9GjIY9c94DF6OyU5SukaTd8ML1n
 BbHMbSK0cg7ZTfhHArs9JBlJ0b1odEc=
X-Proofpoint-GUID: H9m5J9AjwtpWK0RBSHCkZvS1SQuyWdYM
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d1f7c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX+DDSK1/EZ7zv
 4Nf10uWPZgou2KmiEFFpD3EGIuliNRSYoLPWr5khVAGleqozfDjxUP2BBnuOpvPhaFNrgOQc2of
 MHCHWhaQmgsU2PU3QwVwDiy2w7JFR3gVVA9jPx8X1hOkQSWNO2EpT/LCyQqe+XPBhpTiRiyqVBJ
 15iwlEVaYP80I/GPWOLZZbKwyu24d0UKOIYShQuRHCrfZGlo1vlwda/sSLhZJQI17GqsA1biM14
 ehOADeLxU366az5FBLVIE3Y9wkThGzrl0YXosjEcEcZc7iMXdOnbKr8bUR9DqxZPQW0Icuvgc3M
 GSzRnY+QXQ+FSEQPAyNiTaZ7iS5ZCkkT3AqCzj1yJMGROUGxaOHlGAV8s2kHdzOuaTBHdwAZovT
 Wgo2wEHGoDnJyoiai+HPHKy3E3mN2ET09bQs/faKO4PNsXckHF8zm0W1kyQZKOezm80fbnwln+8
 cXYmw/icj3qTu5gqG+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026

On 20-11-2026 16:23, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi Jens,
FYI, The dependent series[1] and this series both are now in ready to
pick state.

[1]
https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

-- 
Regards
Kuldeep

