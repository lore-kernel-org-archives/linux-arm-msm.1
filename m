Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285381;
	b=ev4U5psuhxNJvNSPWOHN2XdParNBi3a9Ek51zoNOj/hxnI6z1szeCkThkXYTZJfKJmrm
	 pDWYmvjf5DM/ImQICnpsAjLcuwmELcwJTdvyiwaEIPo9bnoontntIhXGyksVWv2ZSaDx/
	 OAxuv09ANChgTUJmXe7raOz1U/yUceHVhov/h5PbHd2KFEfQ96yBCwtHNVTCOJCQZAJLq
	 DYAfxyU6gJBsRawHHHFRO2xMfppfHSNrU+vOFjM3uns3df/JRqfTq+pKF1CodjJenmIkp
	 QLgyq3+19LkJMkChDOxRMUloyxBUZKAWh5eczPsSgEysAYfnHnf2rKUq9RA49WVxOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285381;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=wkQQMigJOirtFK6x0zHZy8tJnrl4voeVdBn67gUFLk0=;
	b=k51xPlpkleZt6LJKMU3QL3e+BEtpFL3DQSawuSDiwNRq3vw40bHCh7p1j3hrbR8c3K/d
	 fxVT6dmjTHME2Mt26Q2GPh/efrTi3CcskN+R4nxqfqd7D1eCVeRjYR0K0mTS26FnLZeej
	 apIHAc3CW9z7GgMbWoepJrnTeAUW/PHNUx5FuS9lIBfKmbpULMvzj3Dr0KK7RmywYFhBp
	 D3gk3za0veqdQ5dk02Ji8Le/xDXu4FBtCrvcfE3wuCIuoejzJltdTQ03XudPkrcu2MHv4
	 PVZkZwuDQXTYxG6jjGAJU2wzFLJfUq6jLBLGLY+xVIQwn4LnGNG8DD8+ZE+MhoLVs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=farias.me;
	spf=pass smtp.mailfrom=farias.me;
	arc=none smtp.remote-ip=91.218.175.82
Received: from mta0.migadu.com (out-82.mta0.migadu.com [91.218.175.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B026606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B026606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=farias.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=farias.me
X-Envelope-To: linux-arm-msm@vger.kernel.org
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef1637920f360947;
	Mon, 14 Dec 2026 21:56:18 +0000
X-Mizu-Trace-ID: ef1637920f360947
X-Migadu-Flow: FLOW_OUT
From: dev@farias.me
To: linux-media@vger.kernel.org
Cc: Martin Farias <dev@farias.me>,
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-arm-msm@vger.kernel.org
Subject: Re: iris: H.264 encode on SM8450-class Iris2 (VPU2, HFI gen2) cold-resets the SoC on the first frame
Date: Mon, 14 Dec 2026 15:55:58 -0600
Message-ID: <20261214215559.529696-1-dev@farias.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213202621.158194-1-dev@farias.me>
References: <20261213202621.158194-1-dev@farias.me>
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

From: Martin Farias <dev@farias.me>

Hello,

A follow-up with new data. The reset is tied to the encoder ARP internal
buffer.

1. Downstream reference on the same phone. I built the ASUS GPL msm_vidc
   (AI2202 34.0304.2004.108) for a downstream 5.10 kernel and ran it on
   this device with the same vpu20_4v.mbn. It encodes fine: 30 frames,
   640x368, H.264 High, no reset. (One detail: when the bitstream port is
   started before the raw port, this firmware raises SYS_ERROR
   Err_Fatal venus_c2_parsing.c:1231 downstream too, so my tests now
   start the raw port first.)

2. msm_vidc_get_buffer_region() puts ARP in MSM_VIDC_SECURE_NONPIXEL even
   for a non-secure session:

	if (!is_secure_session(inst)) {
		switch (buffer_type) {
		case MSM_VIDC_BUF_ARP:
			region = MSM_VIDC_SECURE_NONPIXEL;

   so ARP is allocated from the secure non-pixel heap and mapped through
   the venus_sec_non_pixel context bank (SID 0x2184, qcom,iommu-vmid 0xb
   in the stock DT). The downstream log shows "ARP size 204800 secure 1
   region 4" at IOVA 0x257c0000, inside the non-pixel CP range. All the
   other internal buffers are non-secure. Mainline maps ARP in the
   non-secure context bank (0x2180).

3. Mainline tests, with the raw port started first:
   - the downstream property list, values and ports, plus the downstream
     subscriptions, sent before START on the bitstream port: both STARTs
     are now acked, and the reset moves to the first raw buffer;
   - the same, but the ARP buffer is not queued: no reset. The firmware
     answers the first raw buffer with session error 0x1000005, the next
     QBUF returns -EIO, and the system keeps running;
   - adding <&apps_smmu 0x2184 0x400> to the iris node's iommus: the
     kernel never gets far enough to bring up USB, so I suppose the
     hypervisor owns that stream.

So my reading is: the waipio-generation firmware accesses ARP through the
secure non-pixel stream; when that stream has no valid mapping, the fault
is taken in the secure world and the whole SoC resets, with nothing in
Linux.

Questions:
1. Is this expected for Iris2 / HFI gen2 encode on SM8450-class SoCs, and
   does newer firmware (milos) still need ARP in a secure context bank?
2. What is the right way to provide ARP upstream here: memory assigned to
   VMID 0xb with qcom_scm_assign_mem() and mapped through a secure
   non-pixel context bank (would that fit the iris sub-node / non-pixel
   device work), or is there a firmware property to keep ARP non-secure?
3. Is a missing ARP (session error 0x1000005) the only reason the session
   fails in the no-ARP test, or could the encoder run without ARP for
   non-secure sessions?

The patches for these tests and the HFI traces (mainline and downstream)
are available if useful.

Thanks,
Martin Farias / dev@farias.me
