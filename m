Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598655;
	b=1vhOcvubOA80aZBFT6kTzzalKktV+iOuvvR3e9ureBHo9NgaqACdjY0Imkiwal57Zv8+
	 OwABwyhT3WWvRgg1CFBWk2eD/m73ryGnQWySVkpn7DuSKiqoWrGEC87UnFeVe/B1liyQJ
	 u1OLVE5/RKtj9U4m3ShzdSPGXphyup8gc6JRkrRnSTCnu3TKaUnDX8HtNLk0XevF+VB+d
	 U4Ro8ZdkIS9L+Vz2vcl23c5tRXIXmOySUPXDc6ela4QwzALpGkEmj5ymTKHPZRLIBPVob
	 onQrwtY8C9FOhX1lc6Ut7JIsw0sc2THjXbhafQEHWo6pQHvtG2fHGIWZ7ACHVamq+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
	b=t614Dqggiw9/bsabXD5JwkxZTVaydsurAPLffzD55UiMDSKhiUBIyBT4JWnx5+mUAWQi
	 zwz9WbQDEyY//myc/SwMmaQWOp+x41B88T9BJjWZnu3sfaAvcsbSRNxzDp4vQMUlcDeWV
	 x8Nr061JfxCXgfvl2gt3brRG9AiINK/OqrYzm2LKVNaBgKg8oEKAfDGcpBsKl+ZMsYdlF
	 A9cikyVoQejNQlFqvGORWYtt/cAy7nv7tQ0dZGm+f1Yoet4afELNpcOQTKiPXiLFP2624
	 tixoQA9G9XD7oeF0PKicD9m6OMVVr0dQPsoZFMaGbcsyFz60Yso9Vqqkb9WcPDYVR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIXICt7X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ebyza//g";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0652E606A689
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0652E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIXICt7X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ebyza//g
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFQS303318
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=; b=mIXICt7XQ6FuJEco
	RbWCE3hVArovxD4RQ4C7ThEzsUw3BlRXqub1jlVRnNu0wR9zkyRFmhUDPTMN5nRk
	kZoBUybNiYC4u+aXzKlGWfwr6+iOMxNhvN/n3x92vbI3LQhDWMPl2gv3/vGfa1Ad
	2SyxPeOVLyGP3zPFcwsHSlBIKbVEoyQe4SkxjDLgIGSI3cd6WCdsTLlkigwYeeBb
	Al4rcnnxd03t20Fe38/jKqGdYnyP7Af+MX452saQu+lRzrF6pjKadBme794lpojf
	ScUMBUe5xvfKz9moUfrAOLMV+dNCXpFIDdVUIehfO1+M1ndO1YLV3LLmzfhbw0Rc
	h3au0A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e02rk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:57:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4431941cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598653; x=1798203453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
        b=ebyza//gWZniwSKlStiVb6plbPHXVsJ4GxQQOmUzpS9vetXz8PXrwEzMomFIt1Cqbi
         izkryguA3HpJbX50Og8/ApnlF0fktjHGm6YHn1jd6AQRslmPiDIQY8oh4R4LmDJrk6RZ
         v4jvSGg2YKs0HMbuHnYhTgnKoNrsPY+Cb1xOG39yAcFw+/Cxspjy2oZBSuI8PjKYgJ+o
         ZrrcecebVBvW9YTU/Ke3YcPPPweB0A6Y+wfcV+MYSEN2gScwPTpyGMADlCRKsjOmflq/
         93PR79VzLQ/xKyJhrdUHCkCzyxwZL78KWkN9FM4TgZy28ivprfdiu4uAPQqtvplek96j
         q8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598653; x=1798203453;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
        b=IfKVfRx/ZWHSZ4GBgyDQR/odjcqI3VUwvFCV+U+vW3NcSYmZT+LhpqpoLWrzStlZtS
         QZgFShMQbDGPPnbOF92RgFsB4JRpya3tUnnTYWz+MhXdRhW73GtuKDrrvIUAwm6XyPMW
         2ZIf/Txm94RMHbCcfG33qrM6ueFsKgzG8QToH0UKWtzK130JLMuZklKhHjp+Ng2kLdi+
         1ExXtX68bM3kYFfYbuAIfNKFkM7QshcsmYYkpsg1MOH/kDySDua2CkaxpWDzkC2hMu6T
         5CZpbrwTrm7L/cQqPXtjaPtxJpHYc8T3Um55JBocbEcL3/H3AYCol9RSPoIZ+oigL/N0
         uJyA==
X-Forwarded-Encrypted: i=1; AL+hErFohYN88w9DiKQ2u9wLappO2o7zPolnSbe832rRuy6R58B0NuNNNSZbFEEcJZjdJx+zqJYd7w8KtK8oJYKF@vger.kernel.org
X-Gm-Message-State: AB4q+uFRQKYjdlDH7Uwf5w0RVXy/zZarDe72TSwIydVK6Cm/3PKSwM2A
	aIhJVJ4fi1yxP7mAnzx/Ah9YNj0AnM7T/k9F7H8HtGocYmbCgwC4UqRHq4vk8rHGtLkVUHBaqia
	bVfkWBJhe0Qd/Di5dup/ljhgK0QdLPrMrTFaFGOad3wTghD9O+R8d6FVEyNkOHwWXcc0M
X-Gm-Gg: AZFdTZfguRlRriySg1zns0TWkHgRXEdMZ09Yrrc+Dg3+jnf0t+QUxZdkZSLvTkCvRgA
	KGw34199KC02XrBIR6/NjC45hQ9uO8M+9ZQgoIOdboeCuh//kQ6lPVJTa6qngUUL5jrrfMJS559
	wgQAb0tq9TfCkKfAYUmpoydy5UNqikRDy8WfB+4dnlhfh8uBzXT0fqlwafVWQ8GNqEXkW3KCsxl
	WcQjpnkkTa5gxrA+Q77vJQujqpXyfZke+g4H251Wp+2yX2nodsET9aKCD95ywQAFPjksp+hidf2
	CeeidQnoxDVFO6vR2GnUabc+A/ZklGpBqLD/HKKlQcHxYMzVQEWPnEqdBERCNecxDA3xtYm2lm5
	9aslSc3AYPerFCe6UskDsZr8NfLZaGBtUIRcBLkoV/uzNx6amc0Z1WlEXlf0zZMqMRmMqjhqYf1
	5BuPWn2w==
X-Received: by 2002:a05:622a:8412:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-56050a20ac2mr94445611cf.5.1797598652920;
        Fri, 18 Dec 2026 04:57:32 -0800 (PST)
X-Received: by 2002:a05:622a:8412:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-56050a20ac2mr94445191cf.5.1797598652337;
        Fri, 18 Dec 2026 04:57:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm259660166b.67.2026.12.18.04.57.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:57:31 -0800 (PST)
Message-ID: <8bc835f6-92fc-40b4-beb6-26ee064125ba@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:57:29 +0100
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
Subject: Re: [RFC] phy: qcom: qmp-combo: Gaokun3 USB0 xHCI stops responding
 after USB3_ONLY transition
To: YoungJoon Lee <getfeus@gmail.com>, Pengyu Luo <mitltlatltl@gmail.com>,
        linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
References: <CA+m4KrAQZeEUL68dwJnVpO_ftJSS1ed86_XgnbW1g=EN=xKRcA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrAQZeEUL68dwJnVpO_ftJSS1ed86_XgnbW1g=EN=xKRcA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b252dbe cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=UcntCZzB9bRFh-5gN6IA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: utzxHuCk-giJX-EkJIFXKYqN4I0VCSC4
X-Proofpoint-ORIG-GUID: utzxHuCk-giJX-EkJIFXKYqN4I0VCSC4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXyd5N2SlGb66R
 a2HrwP3WGDgNe3WuSMyDD3ltNr1ZLg0gBOHIwL6wPYU8kcZm1Vf7UONJkxpF3w5WRXg3Qn8yy1D
 jdZdL4AvD5BNJg9HRNyOELM5rp1UYko2dVRuiLOlcPmTVWQxK+CA2miif/qIGewDOx98Kq1qm8J
 7VxrTZ10H5/NeIA3uUcCaCOLnZvqTo9VEnmfGwPeCZiFNr68hWOSR20243bGUR5Ll9oVmz0GYbT
 JRyfABB7OkeFQxJf9stWEeeDxIi+z2s/lk2wLv3BtWa3/ny3UkCSWABejXgOpsTvHNK2DQXrD6Z
 w0QhDh1CHaoBhHC0s2GtTv+sjlnWa7ATS1J1JUf5noGCJnktYs1Yaj22FwXAFUdZEnu6FFB4Tg2
 iQRsg9KAnxv0HMbzkudknc72IbskzTnXAcJYiRYTqzHKSGiu37YF0jEMVgefuslv/IlVGuGeomA
 sr1mIIvrY6FoU0EZNUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX7QVy6TTad1KT
 z/Jmt7HG+qr7Hl8VO4wmzP74czDBWeoj277eXE2ZVJMLpztI8TXECcL2YHIws2pn/cGhXbIl6HT
 NM1jsZq8z9CB6ki8/0zfrDUiNDutjRU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051

On 11/20/26 10:39 AM, YoungJoon Lee wrote:
> Hi,
> 
> On a Huawei MateBook E Go (Gaokun3, SC8280XP), I reproduced a USB0
> xHCI controller hang after USB 2.0 storage had registered and the
> QMP PHY switched from USB3DP to USB3_ONLY. Changing only the HS PHY
> PLL supply reference changed the outcome in a time-matched test.
> 
> Both runs used the same local 7.3.4-gaokun3-touchtest1-pllmux1 image,
> initramfs and command line. The stack is based on Linux 7.3.4 and
> the Gaokun project's 7463df37160b device sources. The port was
> a600000.usb, with QMP 88eb000.phy and HS PHY 88e5000.phy. Both DTBs
> used L9D for QMP vdda-phy and L4D for QMP vdda-pll, and declared
> mode-switch on the test QMP. The sole B/C change was vdda-pll-supply
> on the HS PHY, from L6D to L9D.
> 
> I booted with AC connected and the test device unplugged. I attached
> the same Patriot storage device (13fe:5200), Type-C adapter and USB
> 2.0 extension in the same orientation, without a DP display. First
> 480 Mbps enumeration was at 600.413 s in B and 602.532 s in C.
> Both runs logged the same QMP mode transition.
> 
> B (HS PLL on L6D):
>   601.750124  SCSI disk registered
>   602.372963  QMP switched from USB3DP to USB3_ONLY
>   640.995390  xHCI host not responding to stop endpoint command
>   640.996749  HC died; cleaning up
> 
> The controller reported HC died 39.247 s after disk registration.
> The USB device was still absent at the 114.85 s check.
> 
> C (HS PLL on L9D): no Stop Endpoint timeout or HC died in this run.
> The first connection dropped 88.300 s after disk registration with
> the cable still in place. The port started re-enumerating 0.336 s
> later. After the disk returned, it stayed attached at 480 Mbps for
> 90.092 s and completed a 32 KiB direct read. An earlier L6D run with

L9D is correct. It seems like you had your clanker obscure a simple
question of "what's the right supply" in hundreds of words that a
human had to chew through.. please limit the verbosity and get to
the point next time around. Submit the fix as a patch, please.

Konrad
