Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143748;
	b=raKQ2V4wXB6tHPivDOZkoLH92Uu6WEvT1q+OxAoQBVDGnO2eaX6VkRlllG2sI7SGnHh1
	 OE46V0dMoxCs3Chnt4kULc4fYneYJLbJRMiZwnilbCzvn/4EE55ypue9OzBnjhPx6f8Zq
	 woJ5r3ow2iunye2eIgdPudha+wlEhVoKCEeEzixKAXyKq+L3z+WP0sPcL8VDbD5ge86pA
	 6PdyIHnQcyOqxl15PKhNN4zkmfXd2wQaOahw5mVcinQlUl2X0Ge7uUfwJ7bI2jKNw2pb4
	 l+XHz5l46qWOyo7A4l1bsDT8oFRphQNC2QVwguAE7cgyTYLxIjcAurHg21U+o34lAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
	b=YniQBroVq9ZL5t3aNIHZ3sEhpM4oO4spDYyFZCD/3ei1yJ2SCMxFfJnzisfKzcg1DVhG
	 h5nU4GaCpyyrnvi+1lpjHgJQuRvsa7qOg2KRb7CRs0iBLoacl6/ra/Y2lImILIIQDWXpd
	 fW6m/HtBWe7gDWHgNQaqX59nctxFEh3Ij/aL9K+x/MfNE6fkGg9oLg/izQRuYr7yUCQhc
	 2vx0oZ0oWzxpkmhhKkBFCZ/kgX+I3/3ZebVkfmSW/wVnLyFsZlB4A/Ann4eLTqP8Ueh8J
	 eRm7qUXbcQayckh+MW28J+iTW/ms9VsQd5IWti4G+p6l3jqvtScnr6pC4kIpQKfL1Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMT2oYcZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HySkK8XA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC80606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 06:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC80606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMT2oYcZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HySkK8XA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIagTn1647535
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=; b=ZMT2oYcZdW/U+RFO
	ITVEol0cl3lEUF4CONnhb4IgB7YUvn4oMQDZoA6vsUwCxwbdZzb5F0Q6fORNEX7n
	5qoT2K/FuYEPlQRxPQaAVC+ZUC9uTWj5Jc7SIR0ws0ERO6WvHdQwj6MJ4xlyET1c
	/kSpMVaRFCEwl/lv9Sew5rvSLvA9oVwwkX1GmUI6fUhHhpPRGXOQISqMQnuKnyqs
	iqMiddLqyX4KH04Ts4WgiRsaP68N2Ups7zABt+H6LTc20K/PPOvZ763wj/5bxafR
	TbP0GRa1o3VMu0LlhNw5Hp1MTxVn2bH+Q96rjiqHHZYjhZS7IY9yGt+KCjAsJObE
	OWIYLQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk624mx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so3185127a91.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 22:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797143746; x=1797748546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
        b=HySkK8XADSA1AyIvAFnnzoAjSl3nue7epUuJrLVjjZHRfjqBw/zxBptZQx5jmW5urk
         zADf5M1gzg9IF5OAa29ct+nVxxuhGhblio3wHGS7iZHHfJ7UZjUJQRdzDdyWcLBmII/I
         Q50Zj+tLBae+f2Ey/MWiH6L92n5xcXxqVQSv5CgFUfXAb61DNSiaiBbYvsUFQ4RFcS4J
         sEZMFdAnYTGxnCNjaapr4WVRtwMjVdCkX/bffLG9GGmCEqGwgJXjjBCRK9F4LySwuTkQ
         tNWKx2oXL6Vb6bNk2eMyFfTcPAprIfcfea8G5KbbGs59gDUGLlnG5UkTWZA+axUBtFTJ
         Aylg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143746; x=1797748546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
        b=HCXCBhCXQP+NBtAQxWBUEnztjRB2+dIWzd7or6JnSF5P/Hutt311O99CynJnOpXF3b
         yqoLan8EATdVz2kMOzCsGu/9tBD5+iTPv17KTM5K3mxAAU4J+FJVE+U9JqtCxCNXa5Bg
         QxKrClPWls2b9mTtlbV30odtpb5Mhpm0I3Fx8Tx8s+Om5jPOGAM1LOvrgVndnw5I/lgu
         fy28+6oBJaJWf7NzSXImgYJb3X8whLGZEt9WwgmhwS1gF6YJuAxJJ9KXxcRRB8aFWygu
         Vig0TVK5Itf1PSMbKgl4n7dni6zoFz3mTZQixTwR6vWpoUbx7ydw8OJHrVyeG31RE7p6
         0TUQ==
X-Forwarded-Encrypted: i=1; AL+hErHn95y4sOVy4V8g8pZm8Mp9ePYAzDJ6UymBqffjGhlDrTDXp+EgEaGtTIDDbVbQNBT0gf95v6iSuxdFg0s7@vger.kernel.org
X-Gm-Message-State: AB4q+uHmoY+k9EvFSPiluLzYYTMEq5CwD3AF/6pI0Olv2g5FYCaLkcqM
	Bjz0BdvhSKNqcxSwp5Y+l+TsXxQilPhoeti63PTIcu+Wdj1O5MYyku9KWXuA9HWk9DYfqoBOB3V
	QJpYMVIRakF8A848as1LcF0fPuir9pHVhHlbp/HqIIHcoBkQIMADWbSHdxxYUKNfPiy5n
X-Gm-Gg: AZFdTZfmE9Y35QeyH4wCEDVs59n9iJxLA0eOvUJ1+i7Nn6rLu7W+hPfX4q7t1+etB5F
	IT162cGScGIt6lPrPrpP30TDIGsLgNVBpIygRA/1NQ+o3g14tdqLG7T04MxAd5JyH3TaZB0j+IV
	eW+NMgdG/2lL0ZbKAkqvTw9HjQSk9v/TlyBwXIs8I7/dkpUWJ9K22z7ubleQsp9/dN0PjBLHWHC
	zKmhNTTfP3ToRZuKPZn9fhAfHijGsVDPRNFYP0KQjS3lQv8kMp7pqr6iD8zfKnDvIFwkt3TPnvg
	ZYq39mHmgP2+PcQVHc6auO7IXQaVcMwXTWaAaQi6yYp0akX62Llqcks3N5kpzx3SN1wFadC9Gln
	FzlqE/suetdPdQAomMyDOh43ghZEs25UerPmXaP+ommkJU5kJslHyKPR1Pv0vGQWcLGuCsik628
	jCKg6tad77vSomEQ==
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2713871a91.42.1797143745614;
        Sat, 12 Dec 2026 22:35:45 -0800 (PST)
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2713864a91.42.1797143745180;
        Sat, 12 Dec 2026 22:35:45 -0800 (PST)
Received: from [192.168.0.4] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm10872118a91.14.2026.12.12.22.35.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 22:35:44 -0800 (PST)
Message-ID: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 12:05:38 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: neeraj.soni@oss.qualcomm.com, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        sophon@radxa.com, konrad.dybcio@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
 <20261212111436.1509928-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261212111436.1509928-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAyNiBTYWx0ZWRfX4Gq+HRqEOyja
 N1VGcYVAVj2Evb2ZFBeKQuAIh5GXZzC+Chjm6s1W1uwU82RNRQjG7yq3wHP2dsjmbFW3AlD6nCt
 0pK4LLDL4FSO+9FCR4lq+YqT0eOIMrusKp3aEzwL8C65KReqKjCvlsduI/lNvQZzvgd/gSYyJlw
 4PeGF0sxS3hqKwqdciuSJkFqETOAcgj6p0rUDCfT/fi/walGgkaufBYVAt+JcaG1ShjqD90vmqh
 igOZRpsRbJrMhQrJg1ENOUHlEkZiWY+pVLuRNPDS4xffyCpd0EDFPYx0HNaarWcySclatChWFyg
 phvgzqlvjV4pndUWyUVMcALqCRrHn8667FkuxI9TZJLjuXd7YOOmiUxN9Uh5WXKm2AGwsLqwJCm
 dBt19czfLAqx5w8m4nqbPt1rBfwnaorvRcWUbZCSwpO2/zc334++UItXBicjhBm7EYs5RrQ+hvz
 kJ8p2Wr4p93aO/utUng==
X-Proofpoint-GUID: ZkMnoR8_UoNOg934gwx4VCAE2OVIHVry
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAyNiBTYWx0ZWRfX2VIUQZmo+pxP
 4aIIs7MjE9Nw5IP1yrKGyM6/n/QxJYbjC5ci+nu8MoFKbgqShjmnoLY0kEp67dmEZmurF4Tg4Gv
 odbRYRmVlEZqwe0a5PEXe88Sdq+BZOA=
X-Proofpoint-ORIG-GUID: ZkMnoR8_UoNOg934gwx4VCAE2OVIHVry
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1e3cc3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=Gf9NfAZgQCBrcEQnxWcA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130026

On 12-12-2026 16:44, Shigeaki Asai wrote:
> I am running LibreELEC on the Radxa Dragon Q6A (QCS6490). I am reporting
> an issue that has arisen on the Q6A following the commit 2cbc3fca923e
> ("arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC")
> that enabled sdhc_ice by default.
> 
> Issue:
> With the device tree (DT) left as-is (i.e., with sdhc_ice enabled) and
> the kernel configured with BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y, the 
> system resets during the boot process without any output, and then 
> enters a continuous reset loop. No eMMC module is inserted.
> 
> Observations:
> I have confirmed that the ICE probe completes successfully:
>   qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
>   qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
>   qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.
> 
> Subsequently, the system resets when the deferred probe process resumes
> (occurring before the sdhci_msm entry for 7c4000.mmc appears).
> This was verified via UART with the keep_bootcon parameter enabled.
> 
> Environment:
> The kernel 7.4-rc6 with https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
> patch series; boot firmware is the Radxa WP version
> (BOOT.MXF.1.0.1-00549-KODIAKWP-1).
> 

Glad you reached out and would like to assist in possible ways!!

Can you try with this series applied too for sdhc-ice?
https://lore.kernel.org/linux-arm-msm/20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com/

If still issue persists, kindly share the logs so that I can check more.

-- 
Regards
Kuldeep

