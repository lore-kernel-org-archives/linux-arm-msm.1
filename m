Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079955;
	b=eV57OBZmtjgLOO/lP11UfRVNHk1CtUjPQHnlLajvkgY6hyrGAGReijDVW9zP78YBXkgj
	 BaAYU1N0gaAzqArGKoDH1+5Ie0iLYNF3mokVieysU48H5oPTF3uWvExO1gmFJYFrfnUna
	 EKgAdDLhUsqt1vqC1dLInl/V8NdeAmJhdBUuqxOBJYnXyXmp9fbTCZi5JYoAn5n+VwxcQ
	 JLWTfzBf7lyuhQZaKjQBEliIjwRU0447znLZn+tsI2jaZXOoYn/0T9Cy0lVlddzek50zu
	 yGTVmcZTtbG9GUTq11O/Z+GRwtd6oprKaX/P3fUS+giFeEU90rNk/6sg3eG/zz5pCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
	b=amaVcv4HrKe15yMr4xT2JNzvIZoQhkTdpKMzZDOWt8Zsc6jpU+wGXbjfW/Kkp0ZFJvux
	 JHTZtWKoc/xKu7I8T19AOdhh21nYks3VeNwPbwknfizjMvwqJc0O1UAJ+EQUfyOvjCKzf
	 O6BN59msl4+GMvGn+PWAdzcJjhyBxbsqkObn/lhJh4rkb6m9LDe3QuGYQuj+dXGRusCfP
	 /uqbl3TbK2aUXxuOogBhUjBPPq9Qg2Sij5c8aNfB4qX+AyBdwMqF53+8iXkyYMJMy0hZ0
	 zmoMJaZvaK6L+HLcIngs34eDYzKtSQNT+8FHS9mskqVwWo+olXTNrUHRenGhFHd30kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwERcHbx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+iOAaeQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180F8606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwERcHbx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+iOAaeQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aZ85298939
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=l6rdTP8cutX
	UOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=; b=XwERcHbxSal0ffcUagTh8tmrPyq
	Z2v6dC6eJ9/bP4tQ5yiMdYDQxPcuVNU7jmIY7vl8GGsv9+8+cjve/RPiqKN5RG9Y
	MULvSXMc0rVtT/dWt1/LLbEgihSsYqf9zs7DiaNilwn1nDdPozU7UcTuXn7in69H
	I+ay1FXT7NlWWejsNy4dJxlEQ1aArVa3Ot09aaIFGL+VWP5fbIIIamlwN8vfD6O8
	HLLqrNhvGyPSGBUVynm7v1bU3f3xCb9obyvkMRnjIgo6epYXnZXwHZN8uslm1kUZ
	p2LKmuGlzYwH2/S/FnJLk9bL/DKkd/iftGdAZY4Ne//PAIjaOEc+orDCLDg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stb887-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:39:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so1635814b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 18:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798079953; x=1798684753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
        b=V+iOAaeQi0lHvWCWHjNxXZen6hH7n2SkJtO98K+ubuJ4ikm79GEl82tlrJELzXJ2CN
         /emSY5oHSJ0Jtj3bQtftd9aEsi5pH0lux8XhK1hIjK6w+RqvF5AtFUJGO5TA7b7qIr3Z
         kEQ0J+8jU0y9OMjV65UlSOR0633JBpKdIDeWQmH6V6JPCQ0hi6U62k4Vqd9mpNWLbxWR
         x8gy/nhW+UhMhY536qDKa4fIfVyACTrHNrcXAYV/qMr6ulqKI38bB/XjRj8PvUTj5tc6
         68plKiHyPLqoYX0klV8CvBdk+oN37j6/Jv+8ZZNI8u4yoZ+gPllJHKMuEfrvxC2HAFP8
         JZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079953; x=1798684753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
        b=HPnTs5t+J6C2z+eVrZQuU610SGq4xuMuX60L3o4u/Rs26UCpbF6QSL3QJwnH/vzywe
         o2nTogQP0KGw/oNfcZzoLlM7Tees4sUfPiKzl2qLdjmr8zTrQ8uJPcTu3iiaCTk9aV0e
         GYyiDlxpXMlgsqgdd3tYUA1TSSgkXrJYEhj3GY/k8eb/4FNSISZ4EGQkzhyYkGqJeUHM
         lgReW1YUhLAmKHEq+elgQaHtBnCFpTfveWOmS7m8XJTHBTlSGo95jL5I9s068ftZ624M
         CR2PIAKDggwYbL0MZ02LMKSBB9JR9+cRnRMaVABFekcrrjICxx67lLpoyfRuJrwePwfR
         R61g==
X-Forwarded-Encrypted: i=1; AL+hErFvjS/rDFVf4gpsL9NKBWwb02a+KNKF+QYUcXKt+jYDfrnzH0wh8h0gv1yAt9W7mgxLPGdmjUod5NbXRDWS@vger.kernel.org
X-Gm-Message-State: AB4q+uE3qKtCRxn2T9Xxxdbd0gRUoJehBa4pRTyiUM78sHr9TZa2LXKo
	ni9fW7exJj4BNaH9OL7/jNkbgaOWfomo8raF0mv3z61KdEgCH5xBtP9uDKwdy2uXX4nvy2KIf+t
	G2mE9sDnPUMWuLR5hpmmysp5neSwlKB1JG7hMHjNBw8NkcNF1q1G5nUU6n3YwrSGeJ4O+NZl0zy
	Dg
X-Gm-Gg: AZFdTZeY2FN0SsiME7YKkrWRKtgu/5GrWQS/kbRc/I3eaLYtG9dQiwqkaoU9H9Cd3bH
	xAaz1L2TaNmtkq0vgjkVSHntmX8wgBpTyrMAHdfvHgLQqPiiueRNPv+1/3bqX1FkSIQVsJ8YHs5
	BuHiwLP3pfeeaAwu/Dn2SfvcYvzaqI5jr6oB96zF+bsl/aGf5lNLouI1Q4VDv0mcmEW+yV3Dofj
	LLYCpklVfqvO95EqSusCZ3JbAUbo8FrfFzLIwsmDxmM8GTbF2tAb55vB4bJoNtoL82bkbCkt3xh
	YaJ3WfBAYgqE/ORdxdXVssHaY8jwm9iCPUpi0B6R1Ke0Mb2RcAp6e0pA5OBpjza5LAr2R9xgYI7
	2EC9YUWpLVArxXBvHLwSBai5sA2CYk5XJq6fBSDBoIHdsOqWuIpHxe6l+kjgQlruE5T87966dtC
	X52/Y=
X-Received: by 2002:a05:6a00:928b:b0:8e1:f0fa:c6a7 with SMTP id d2e1a72fcca58-8f274c10113mr6558738b3a.8.1798079952846;
        Wed, 23 Dec 2026 18:39:12 -0800 (PST)
X-Received: by 2002:a05:6a00:928b:b0:8e1:f0fa:c6a7 with SMTP id d2e1a72fcca58-8f274c10113mr6558717b3a.8.1798079952353;
        Wed, 23 Dec 2026 18:39:12 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12043165b3a.25.2026.12.23.18.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:39:11 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Yan Junzhe <yan_kernel@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read without a regmap
Date: Thu, 24 Dec 2026 10:39:01 +0800
Message-ID: <20261224023902.952642-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMCBTYWx0ZWRfXxRuu0oVS+kkn
 k+YFg5U4Mu+pY65CuE+FGrusKdbFjpxwZkWt388izORXkhbKhlyp0WAy4ZL1NWXfU48eDYrLBcq
 QZJJObQAhDp3n7UWHJ9BiWG8/lgmY8s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMCBTYWx0ZWRfXya4mFFewznvF
 IXQENp+2aQV9hMNXV2YG0hE1oAgbiDEMRmvTQzTO7aWog4P8N5LG0K8jXo8OIxyl4i68Bvtij+O
 HWE8OgEzb2b1GFoeYfzZgTT/GRpiQKQS0VbjnaEn5BvF3iGF/O2H3uQgtPAtJhaO55Jy0deloDA
 0w/sgOFL5Fr6RxtZG2RglZXq8KmXtNQ3cBdo7+FfXXOr3npRZ2iXmixtmibAbapvqEv/wWcLDfl
 KQF20JzN7xpFopx9Hu9PvRxUB4Izm+az3zon21lgnTd2Kbu5+kPFjNBojwgJUBsxRQoIUDPSVPV
 Ii8JunIAogBKtNvpFXZpiwAlIVf9W96UGt8oihi23vBVQZAqIqblceDZqOx0RNQVj7UtqMAgST9
 TSc8U/8UKxpQslTYJSOhv9cZiBch3kPts3j76ezwSeDwgD2uIdl7kmrC95CHZDx0dzRxRTE1r9H
 0fqsnTrXIPWeYG1u4sg==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c85d1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=CCeURvB_Bs7XSXIIBzkA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: xNFHGE8OyUoAtYnxMnhr72H7C6DhCbKc
X-Proofpoint-GUID: xNFHGE8OyUoAtYnxMnhr72H7C6DhCbKc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240010

On Sat, Dec 12, 2026 at 12:44:59PM +0800, Yan Junzhe wrote:
> Only the TX instance of the WCD937x, WCD938x, WCD939x and PM4125
> SoundWire codecs creates a regmap.  The RX instance shares the same
> slave ops, so an interrupt on RX reaches the first regmap_read() with a
> NULL map.

Hi Junzhe,

We hit this in CI on a Purwa (X1P42100) IoT EVK with v7.4-rc7, during
audio capture:

  wcd9380-codec sdw:2:0:0217:010d:00:4: Reached MAX_RETRY on port read
  Unable to handle kernel NULL pointer dereference at virtual address 00000000000001f4
  pc : regmap_read+0x18/0x80
  lr : wcd_interrupt_callback+0x90/0x108 [snd_soc_wcd_common]
  Call trace:
   regmap_read+0x18/0x80 (P)
   wcd_interrupt_callback+0x90/0x108 [snd_soc_wcd_common]
   wcd9380_interrupt_callback+0x2c/0x40 [snd_soc_wcd938x_sdw]
   sdw_handle_slave_status+0x644/0x1188 [soundwire_bus]
   qcom_swrm_irq_handler+0x534/0x630 [soundwire_qcom]

The board then stalls and gets reset, so it would be good to get this
fixed for stable too.

On the Sashiko review: the return value of .interrupt_callback() is
ignored by sdw_handle_slave_alerts(), so returning IRQ_HANDLED does not
hide anything. The missed-recheck concern is real though, since the
RX slave does raise SDW_SCP_INT1_IMPL_DEF (that is the only way to get
slave_notify for these codecs). Whether it matters depends on whether
the codec interrupt is also signalled through the TX slave, which I am
checking with our hardware team.

Are you planning to send a v2? If you don't have the time, I am happy
to pick this up, either rechecking the status through the TX regmap or
not enabling IMPL_DEF on the RX slave, depending on what the hardware
does, and keep you credited.

The NULL map dereference also predates 59aebbbb0b47, the original
wcd938x-sdw driver passed the RX instance's NULL regmap as well, so the
Fixes tag should probably point at 16572522aece ("ASoC: codecs:
wcd938x-sdw: add SoundWire driver").

Thanks,
Xin
