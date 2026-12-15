Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345156;
	b=eQBuHei/4kqglCittIumqeRq4Ro5w+32gCzZTM3VVuKeo/e2RYI/iTafF0iCHxqxLuov
	 9ea+iPYYlS+N5+EzlNomuZzJrsLn2+DbSFz4ZBOS03qBGgmQSoZG0yTSNykAp/pyxZpUD
	 MfuI+HMJAfSZH7utVfdLOKe2GaJ5D6nfqsCwNmlrUQbpcZ0KJQKwoJbMTaD/VzwSkxemX
	 XBwMRhLLxXSPdJ2n35piJiLtjAVqEiPbVDlmEwRYRLTL7E5Lrlwv0BMFL8MUzWcsBJtjd
	 uXi3KFOP1I+q+JTVlnn+zQ82AFTQetLXNVHu85CD/OxRSWEYr/b1MbGhIoyZIRS71qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=buTIPE9/LGnR7UHYFHlkE264I1dKjFShTeIHNbG/eoM=;
	b=qD+AhBuP4yl7fEN3f/YVH0kMSQGjFjZJvC2y/yhlR6ar1Pai3wzpF9Gu3RoMbHT/HEuO
	 76MJ+ulFumqp+lEnacA5oUV62mqdYgoCuqY1Qi5ibrsZLMPnI52GERGgUpgh+aeFteHUR
	 N2hoIynlTFohM2tPA2CYlD743r0OQo2X9vHLbzrIeR2tCfQ4HMTxnNy+5kgS8+bi7hGsL
	 X2oX69FDqU5SjN8pAVAtJeg5VLfXxVAnEYn27w4e9O/pYM6cnleNSsGKUhuIZq1o8khab
	 ghkew02nVodwNZx9T+38HP7KJ7ASJvZ9FU11ro/APWfAKBV94VD3ffcUrzRlbI2UEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVVQWOTE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VM4Enovo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59533606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59533606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVVQWOTE;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VM4Enovo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD19Pd3191731
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:32:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=buTIPE9/LGnR7UHYFHlkE264
	I1dKjFShTeIHNbG/eoM=; b=gVVQWOTE8AlbKZ5/f7POkA+fBU+4McDLHWcZU0b+
	bY+DyuH5w/iw9wk4HpZxq09BWDffSdH4DIPe+2JPjT5xYR9igt2B9R3ubs/KdpCn
	/0P8lZNfsAlx5bhDCMF112UnLAxSeapk91tUiopttXni6IV9cptSMXSb1d8h4yZ5
	jiAiwE095tm5zLBtz7/p45KNXCZBCWgUoWMd2HFmVndsab/iH9+PGWC0Fu+i4cKh
	UtWp7Fanl512FjlRkdpsgGcaFQ6raV/6MNUNaIyjJaqhorPxY4O2NfYx6uh0yZ/V
	P/OhjmQnZ+R1esAnTqluPMuXtWgskc6OowWhQbTyOz59nw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1u9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:32:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so840999a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345154; x=1797949954; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=buTIPE9/LGnR7UHYFHlkE264I1dKjFShTeIHNbG/eoM=;
        b=VM4EnovoU3vnVp/rjDAz+yVyf6F2QJAJV8U64GGCCqlK0dCkFLEsI/obLCC+hENO7+
         A6k4nWVj8kZO6ACn1stHGcJ5cxLCOhQriQxWErIJfDEIqQ+lv/ow6aGVgG12m4PgQui5
         kxqBMPv9SJxsTwAPh8uN6Jt0Y0TCZHExt8e9CKbU+33a1ie5YxDqWT4PXMFQck4DBt9G
         kAX8MCYcZZfQPztpU8enG4YzvKgB9IH2oN2kfPZ5TcG+nbOTLH+9brHn961ywzXsfuVE
         vVXHOL6g15k9B95pDt9Gnj6T5ff11tgh0Av4oKGkK4m4hIpsijIVx4HP3RyV/Tj7xHGc
         CKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345154; x=1797949954;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buTIPE9/LGnR7UHYFHlkE264I1dKjFShTeIHNbG/eoM=;
        b=UVWkj6VEl1ZID4+GDAs/Fs6lzCv/qkBPAnH2uEQRM8JR9kDOo7hyhhvdtvTl1/VBVu
         6X7Q2CrPYqq2k8zLY/Hs02SQaqOiOT90Sh28qguYKUhfUhS1FwdpbVxNGxaATzx/0Lwd
         RIzlZiTdMST9vu+/Os5lfCZXrSO1QFEpq6b6Nhw1vdQRP1WmgDDVmjPS0qHz67+CqRWp
         +xpB9wYByjTBW6eYEaYQkOJFHGEbHVSZc7o7itLFSuAri2+wKXn6/JSlF9bLIQpfW+ds
         4CZWK6KOyDjBVQPyllCAgpwA/KcCcYzYAWTMVayfiUDWhNt14miDgDAuakiwqcLE59Y8
         s61Q==
X-Forwarded-Encrypted: i=1; AL+hErG5o3qa8jgKfxWPpqKg4Ia2WS3YNZu4lj+FmtqUcJJdFHjGPq02ewV4Obyj3Sutrn7rKmv8YCGel5lAQ+eb@vger.kernel.org
X-Gm-Message-State: AB4q+uHlo1RF/82EHA7aFhPq1aD3lDM/KOqJR5ctE8CkpuR3XEcWxmq+
	I/2yKv1oVLDoa0C+6BIPqsobh+dlKeN7iTrBB13ruMxhfMnZ5plRTe0DY7ZnlyyPGN3v14eXr/u
	Xt2Xb0qhp6rKDgl5RoH2AbJQX06Zgov1WnhB+KycgxgCR5bIcAVXNDxzvdl3rBXR8JGMu
X-Gm-Gg: AZFdTZde6pblVKeQMrdBZW2OhCK35rb5B7EJvYg8C3dz3zhzNhpZw5QH2A1P5+wrq95
	JTpEkLBfRnGKWKJm4VwQXyRKybn/8QJxLso1s37t321HUkwGqWClZlkkPNZvA0G4vCjBXunFAcQ
	cVohzpQLlysnUNUBgJwHR8Qhz6CO6rBKCn1wYSV50/P0vjKSyrfMwqM+O4jaw4FFZ6zkWF2gM9K
	1m4HZ10v1duP9Pny/IJqzXc0xzNsRvHeDK+0BmEPwhI6RC2az/oucWgcKBV+TDZoTyB7NSNG1Dc
	3PbFvttouGNGFDe243XnMC/oGPDzEflrCzapiRFZuiMVTGbEik2Kp/0TdCAWTlPUARRz5ybzuHY
	EOKMi7+luE4s9YpRf1OECkIbEuO45m7o3G+0hiygIOyK1bblP3eIIAEIKMhupXUcj+wkY5My5xL
	ruIM4hIkXJaMMcH1ffmc9b6KmqWQ==
X-Received: by 2002:a17:90b:164b:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b8ea00e4d8mr7182890a91.20.1797345154381;
        Tue, 15 Dec 2026 06:32:34 -0800 (PST)
X-Received: by 2002:a17:90b:164b:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b8ea00e4d8mr7182852a91.20.1797345153813;
        Tue, 15 Dec 2026 06:32:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm4418277a91.17.2026.12.15.06.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:32:33 -0800 (PST)
Date: Tue, 15 Dec 2026 22:32:28 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH 1/4] soundwire: qcom: Reprogram the controller when the
 link fails to resume
Message-ID: <ayFPfLiyQVfdQ1SS@QCOM-aGQu4IUr3Y>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
 <20261214-sdw-ssr-recovery-final4-v1-v1-1-79dcb5b3d7dc@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-1-79dcb5b3d7dc@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX8I+aZ+wF4/ud
 lt3ehUC3C7d9taruesCBWAj3pXvzB2uo1sBaK2r/RizCQgGp9e2MLtDStI6Qu70JhCX59bkkVVn
 2ZahUNdW/Wb/7EmibOOfksb8niECojg=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214f83 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=i-YgmrvDl3y2NFOMXaYA:9 a=CjuIK1q_8ugA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: oXCYxdqX2CCbnjKRikpkKO6SAJKOzNag
X-Proofpoint-GUID: oXCYxdqX2CCbnjKRikpkKO6SAJKOzNag
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX5kJ0ywlo84jX
 G9lCbm8kqi+jI4GTVn9rqSe9vWQPXOpp2Av3yLTNJ6ox/UuXKyAEO9jeKlKfwLqD75VsHhWALO1
 EB0Oo08Pf6FU2us74n9QP/q6ST5JoPUais/5Sz2MOQqfSsVBB01SZFMMQ9COool2B5HO2F7MY2i
 o8Bw/aDaqmRwseOutMkDf/sK01jh4/03qoJ/ceriijsA9soiIfeIsMJGa81WJJitjeoTfoLFNXj
 m2zQy7IE+WlY+deBff/mSvrnNv6zTKk6rkgElADYq70PXNiWn5vT37iBbszkVu2NIhOIOBwJu44
 TKdZciqfl8fXNrv5SppvVDJ7Helar4Y1cX01HoC8GNXDZFvzpCa1Pu459E7Bk1Wzn5uhUFatp79
 B1+WsYRj3MLTbj/c2aaqWrX5AYjPW54m2LOczpqwbXaPKzoR8aK3G1A2ZhnPY5V3gPDYgQ7jJlW
 dnOWUOWSrNAY99fhWhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150057

On Mon, Dec 14, 2026 at 05:02:10PM +0530, Ajay Kumar Nandam wrote:

[...]

> Whether the link has to be enumerated again afterwards depends on how the
> peripherals lost it.  They only lose their device number when the bus
> clock is taken away without preparing them for it, which is the
> clock-stop-incapable case, and there the hardware status is the only
> source of truth.  Peripherals that were parked in clock stop kept their
> device number and their configuration, so they do not take part in
> enumeration again:

That doesn't hold on the Lenovo Yoga Slim 7x. The WSA884x SD_N lines
are LPASS LPI pins, which the LPASS power collapse resets, so the
amplifiers are reset along with the controller. Reading the controller
at the start of the first resume after an idle ADSP restart, before
any recovery, gives (debug print):

  6b10000.soundwire: COMP_CFG=0x0 ENUM_CFG=0x0 SLV_STATUS=0x0

against COMP_CFG=0x3 ENUM_CFG=0x1 SLV_STATUS=0x14 on resumes before
the restart. After this patch reinitialises the controller, the
amplifiers attach again as device 0 and are enumerated again:

  6b10000.soundwire: link failed to connect, reinitialising
  6b10000.soundwire: SWR new slave attached
  sdw:1:0:0217:0204:00:1: Slave 1 state check1: UNATTACHED, status was 1
  sdw:1:0:0217:0204:00:0: Slave 2 state check1: UNATTACHED, status was 1
  sdw-master-1-0: SDW Slave Addr: 210217020400
  sdw-master-1-0: SDW Slave Addr: 200217020400
  sdw:1:0:0217:0204:00:1: signaling initialization completion for Slave 1
  sdw:1:0:0217:0204:00:0: signaling initialization completion for Slave 2

So audio comes back, but because the slave status interrupt makes the
core notice that the peripherals were lost, not because they kept
their device number. Since a power collapsed controller can't tell
which case it is in, it would be more robust to mark the peripherals
unattached when reinitialising, as the Intel and AMD drivers do with
sdw_clear_slave_status(bus, SDW_UNATTACH_REQUEST_MASTER_RESET) after a
manager reset, and to fix the commit message accordingly.

Also, the reset can be detected before trying the clock stop exit:
qcom_swrm_init() always sets the enable bit in SWRM_COMP_CFG, and it
reads back as 0 above. Checking it on resume would go straight to the
reinitialisation, without first waiting for the frame generator and
logging

  swrm_wait_for_frame_gen_enabled: link status not disconnected
  link failed to connect, reinitialising

on every ADSP restart.

Shawn

> the status register would report an empty link, and
> handing that to the bus core would detach every peripheral it knows about
> for the rest of the link's life.  So only enumerate again in the first
> case, and leave the attachment state the bus core already holds alone in
> the second.
