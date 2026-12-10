Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929336;
	b=nCbzkqDOo0maweV4oFWjQLk5pcDD+NorXT4oEMqoMtPsNmS8Rz5mPhE2sa4q3IqbRv60
	 BZqTTpeVWDU6akCraxVqDRW/P+FUTCp2CW2/2CJrgqdLn8Oqb25pz5PZqm661ZcA+GZt8
	 ZI5FsDHmnO1IN9O8pJYB3eMVYXzbA2+NZVsezHG91He11OwsC4jXQGRw0jWQyPiL3ohy9
	 N8ifzqiLli5epNyAT6lkZRrwQAPdbEGRd0Ehmlemp7CCc4vTDsRnWGTrZPBmS7Lpc/dJQ
	 0CBMX2iZ/UxmJMP2iOzPHqQ1bIGKIN4HYM9poT23Fcs9N/iUJItDKm//jj9fc/GqJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t7q1Us1Uu4Paep0WrYyDn9w7xcuCJmKIaUsiV/eButw=;
	b=eVvfySjp+6SognC9MmFVsgGP4XwrvVK2CpfjkcVAXjEAKefUxic28piGMfvgSgkU19vC
	 doVT/pJIJx4oV6IalI8bwpwHoH+8IcWg5pgzvZgJfzN4cHhEIkWlvHBfFAneRG1Jje2jx
	 A4Oq56bEg7YZ8FEfwqAC0Czv/8jpt5hYm7PWVTKNXEl2Ym54SJBuBbMnSOU2I+PapEbrD
	 oqRU5LtrxiO9sPmdRmRr7Te9JhELbMGk/2ii02eXOSAffxATaX0PFB4+sYnuETmXuiQa8
	 ls6o+qnDOwh4SXj5a2fn8c+dm2dCBUng1C0qWywFgkUxjkFpv4nMnle1cYigPk4zx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7MdVC7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R9UZ356D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B31606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7MdVC7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R9UZ356D
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG0Jn22667847
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 19:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=t7q1Us1Uu4Paep0WrYyDn9
	w7xcuCJmKIaUsiV/eButw=; b=e7MdVC7w6K2BINwlzxAHckZ6i7jgWH8EqXyBXI
	cClN4ScaBT4/pUfsr1BtI7S4bhhKXmW6kAXUi64TDJpGZh/X84rO8Xx1kpLnWdQv
	KBhuKK5urIGJ/gS/i11UGSF7ee0PL02cZ1RV9ToiCh91GHmnt/QXpyJUZljVsfjH
	G16gsekPkfZWxETG2HJs2BwZrtc8EvyzWSD3UUpUKIHLHuOcQYl1hKaHSyKd3vin
	geAB1k4oO68/N0SMkE+ep5qwNM8+DNCeiFlog5qzIClrMpprS1xsRf2/mIdPuE5k
	1PYdz31LWgiqU1LoJDIeqNVAXNdPtnmjyuO72R15y9Jgtmzg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s2ejr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 19:02:14 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso109090a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796929334; x=1797534134; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t7q1Us1Uu4Paep0WrYyDn9w7xcuCJmKIaUsiV/eButw=;
        b=R9UZ356DT7EeRC/FcshwtzjPrEzDrw7QiY7h8OkpD/9fW2XSMGNPCTiR6y+fr/bLjo
         kK7jFh1dp1D4cpGanrYEJzJzdNHb2GfeSQyrHC1k33WQyk8GA+zkFCGzhys6QWWCh9kx
         x1jvhi+IoCEvES18Mbqjjc+GsIkTir0OIN27iBAQk+YXhh5p6eUtnE5yJrdoJB4ED8Nq
         t48dt4VUNWWbsbYFZOkU0BxISTExyZuyV/YAjUD/DkMawUn5vCJvDSGyBWMuPcrIunUk
         9eYgK9/NA7P6tI03MaXmd6iBr/NNZ5Ptr2A19gvHGjo/vS1hy0kGIbL6xSTbqbr2OGDJ
         SiqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929334; x=1797534134;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t7q1Us1Uu4Paep0WrYyDn9w7xcuCJmKIaUsiV/eButw=;
        b=EfaR6P7jcqu5x3ukTbw/+VsfHiwm5zjFkp8JY39aR/K/SkTH/38zpKrUqcZyNLzxWD
         7RFI8CUzn6ZMEXqQyRvqN1I17Ur76dKvbVcsjcTIoJaObsRLhcyU3JvLgtDyE6WvDsY7
         5tZMuiSSP+vQy5OQZ4yRU2+q8itzwxa1LmdU2nYMb2yeWGGC3GRJDY++7vVzksi6jwdC
         7la8ejcY6wKthGU+xpW9LXOz6nxFrzTizppfTbdSCt5Ex/cNE6UM9S97LR9nQf6YRLLq
         gkK3W1/1WHsgn10tGC8+UY8nDqA4y/6K/l7FAGdwUHFEhQyR7LZ6SS75/1dYDO5ljcUw
         4UKQ==
X-Gm-Message-State: AB4q+uFc9KnPp5oQ+5rjMipK3d5Ii6zUYB1PGgXxCQ73iSkMhVD/Bc7g
	WvjVTeJXfMgGlZWxFH6rOKbstL+1iQDvLBE0M18mio1KfExqIuBTHPZG/gRJZwN78VWUg2wXffs
	k7YFPO5fpfOQjVNWtarieV5Upmh4zO2Pa75KY6GMdvQSwdENqFxT5Qw9EAzrkjY9EQRD3
X-Gm-Gg: AZFdTZd/L15K40QyxH0cjyySCe1LwNgLXD6nfkl8FaKjiZ+aKddeP8huMZqxPLawVU1
	y7xbIEtlHtPqKH7RhBePxHindTQWdn32GSKcwdX4+x7/7BycW7nULLcQtVK6SN8iOJv+e/19PF1
	s6tRwSWOPDVNwT/vkIbpBPtaTm+Dq1LFNevVt7xeNSzYZe0ss92GI0HBhAg232a508EG2vzuo0e
	fRFNLCr077TYb2mTNHHdgNgtpDuMGOoc1SQwwfOXtdX7y+PAf40WY0F6nvqdMcJ2tHVqgXfkkJA
	U3fUwsZS63tCjg6cJf931HBFPq3cOCO5nWpTAHB4AVSrEUWs1uZg1r8w2560O6KOqttY0NoKd+r
	73WXKjvdtvBRYOCrhQTIcpCN0sYz/D/Q4LEBlJEt/vWGl+0pxKGUNyU/X4lC1wjZXATPDeEwX8M
	zF20WD2YPmDg==
X-Received: by 2002:a17:90b:4f:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b8ba86781fmr10228a91.38.1796929334023;
        Thu, 10 Dec 2026 11:02:14 -0800 (PST)
X-Received: by 2002:a17:90b:4f:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b8ba86781fmr10189a91.38.1796929333510;
        Thu, 10 Dec 2026 11:02:13 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b99ef49esm161497a91.13.2026.12.10.11.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:02:13 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: eliza-mtp: Add audio support for
 Eliza MTP
Date: Fri, 11 Dec 2026 00:31:45 +0530
Message-Id: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABr3GmsC/yXMQQ7CIBBA0auQWXcSwMZAr2K6gDLqGG0JtMZIu
 HupLt/i/wKZElOGQRRI9ObMy9ygOgHT3c03Qg7NoKU+K60k0pO/Dl9rRLcFXtBIefJeG9tbC62
 Kia78+R0v49958w+a1mMDte5fbvyFcwAAAA==
X-Change-ID: 20261210-eliza-mtp-audio-8003bb289499
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929330; l=1239;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uqsdBh0HQWlmizmP9CO770ysIRQBnrrnNBqwrMIi0Nw=;
 b=vwX97KzjRX1ZteRBa2WqsM9I+QE3SZrz8f+JWBn4DShzD/wdJRgSuttxXTNCmhS167xoHNZSv
 pL7mTXMqFvpCtR9VfNPXGr3CdauE5qD4HFHCrYb8yk9bODRmfvrYKaM
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfXwmcPkKL4PR29
 IBYd6i/mVhaONJFUIwcX9aRjy82rmZdV21Xtq+nFXx7ZXQq8gBHBcq48aGgz0fqwbvQdBkFMDDK
 WLQMCj93WMNyeevIwx+Ho4+3e+e28u+4wDJrUbvBH4RR5mhwZQzK1ZrhomS5YK9ILKUtUeHBlY9
 kbnnenHVTmsJDXyRwMktoMfTUxo3hf5g7q/62GVNFMtFb4WpSI45sZyI2JlLOoGPYh+zQqtY9oc
 WK7b9+IYOLqCY/N8HOsm7COr96vPqKCkSBMfgpdm6/ktmvEjDnBx2GNTaOHHD7/F/+9QIcABQjp
 kVK9QO58c9bhyGYpudVHdZ8SCKV/FKeHzL7N3574hrTGfk37Ox0DADbz8iMHrQRbn3KTOX+ZkTb
 3Uxiq3zvsLbI+gZzy4LVheJzQ5bTCKrWLjADlAJF58GCsikXc8bsXHPgqB3CPEYELMKyLJ8B8BT
 Hb+1WECEmTfa2wsd0GA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfXzMp2k7UGn8JR
 QgvJTatNq9Hl9TdfI48koRShfphuL/5JEGpAPoBHFwXPYJiWX62D9GV1OmVdN8xUDF6QwGIfgNp
 2QaVunhfwu6EzB93lkjpQf/laeE/OQs=
X-Proofpoint-ORIG-GUID: kL-R-6_82HpP8ltqZjXovopjOWqeFJMz
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1af736 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hx-wbkGj9jFOcuEboEoA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: kL-R-6_82HpP8ltqZjXovopjOWqeFJMz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100075

Add audio support for the Qualcomm Eliza MTP platform, which
features hardware similar to the SM8750 platform.

This series introduces the necessary device tree nodes for the
WSA8845 smart speaker amplifier to enable audio playback, DMIC
for audio capture, and WCD9395 codec to provide MIC-BIAS for
onboard microphone capture. It also adds the sound card
configuration and audio routing required for playback and
capture.

Additionally, this series adds SoC-level device tree nodes for
the LPASS RX and TX macros, SoundWire controllers, and LPASS LPI
pin controller nodes.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

---
Mohammad Rafi Shaik (2):
      arm64: dts: qcom: eliza: Add LPASS RX and TX macro with SoundWire support
      arm64: dts: qcom: eliza-mtp: Add sound (speakers, headset codec, dmics)

 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 235 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi    | 158 ++++++++++++++++++++++
 2 files changed, 393 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261210-eliza-mtp-audio-8003bb289499

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

