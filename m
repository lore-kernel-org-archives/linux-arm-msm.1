Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139261;
	b=2JzZlLCMWt6TIQsPcVUKOwqCav/j3YwAju0cho256hNaOzrXoVZ5yUEkAahmlACW8vEy
	 RmMbLKa2cN3o5kEWF2MI6tnshlPYT7VvKDoybLUt2FRkly8GuNrnSwfXG//83vb4w4ydH
	 LJGzgV6Sll2SEzdfu2bctw0PCh+BExD+SuzVFSigWhwzUmSNh36B+5Yj3wL7+pn5tzVMi
	 cL6QCtGVYEvbsmn3FzcaM9t1IhVezLUa+6Er/Hs+LUknpCA/RJCpCDYWC+i6+XagXlkSH
	 UutLVUlvU4tkXHk1jYaDWmeWp+K+sr5+gmm+3PF2vwMEkode6+NT3Oi1zmYymZuA+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
	b=ijxH75rIwlTr2xhyQW6ujQKElK2WXwNmNoCvzPaWPsTm/m8+r3BOlZ7gPPE8ubnD16TR
	 M5VECr9SNaTs/DILYJrNyiANvU7IIUS/Kjy7PD1YIX8LrW7oaKTre//YJVu7VRrqLGXvT
	 Lpvbgc+M6c4iB0zvNMiCpOU06PeGsVh+4mFUT3HNoy/1DI5RmS124JW4wbA+9ffF9mcXQ
	 zsb66fdb0nVaJU+PZ+1+erJ5Tej5rT+F5Wq9Hgn7/kSJUQN3mkI4rMsbzEa9gDKbaSlx9
	 fT7oPADkNigb4ZxM+mVk3KZNt7LK1Qa2J3DVs2mLKiTj2Cv9iOzVj9RUotKbOKCuZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwIBEhTk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402C2606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwIBEhTk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7mBs087744
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=U1Jdcllfl9nLbESK
	wB9sZmo6NdzEyoDSeAWSLqHzqIaOe/ztjp3hIEXAQcBQJ7GHjT/YgDRTRnHFAk9s
	P2uR66gFjhCN/Bv56q9Kfw7ONGZ+mVvXlUBtuJ6zDQpxMPnzZF74l6u6nNYLd7Ee
	fP6yLb20j5UJqUb/t2ZkTRsr9ZrBQINKcncfrqF6lQ4Fo/p+6YqVbd0mJecfs141
	KqwSN8CWDGvXikJws1jqRtAy4KKBdq2LXrA3/adeU/ZpK6y4F+FqpSPdziSUBDTV
	fgd9fzqYvOHlCowpM4DQeo8UlgMxR/HGvapHHddY3KkURwDAXavh7sCiqXaL53Fi
	rPFx2Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw793he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:34:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13857068eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139259; x=1796744059; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=DwIBEhTkae0CX8LRScq+8GgoRfUaIo5shB5vm64HtO3y49bswKHGnuRdoU2mmTiozg
         7p7SkpmW+aKBszJEyH2fkxJYX2juzAtBiPNNS336hUJBdVQMAIHLM2i8qzjjgLv6Saiq
         fw69/nD4DxFuyabhLL27u18EXYMkApWZVVF6j+tAGwwsAqy9A23SmgWRdDnwstV6bQvn
         OPbiZx37iIR1DvpnzX3CjZj+Rrj5lPpcQeP0EQr4D6JgRyaHEl/QfAO9Oqi0Qc80jNqJ
         AX5ubIEYfVBYbmWRnqagJGFwv4gc330Mqq8OjZzjVHatdwT2g1eTrKLprrBVRnveedQz
         ZPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139259; x=1796744059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=vQcNEUipdZdaEQVBrFZcOkRkSw9X1Gwdp/vvW7Vd1pLHamMWgisKLlaeE8Ff+KrNov
         wkmuzD4sUlZCa/DjDhx/TQEaiMRRFmMsJbem3JqNNUP913NsOXOC3PwlY2ZMdEdLu2gz
         sllVsapfUioPW/lH5hYSZfjst4oS0dWGQoDcCHZrsa89IsUnEycdpwcNKijlQ/oAlnkw
         q34uTMpO/tyyATUyvSHhuii4uigyAjA7dFVEplXHw9+Zh0bESdJ7QlHo/S99F4aQ5dmk
         HbW+ldqpe76P6qS/jd+vu1pc4I/uVkTeTZZct5HAPK52CgMgwFFqlpkTyMvk0gC0QiT9
         91DQ==
X-Forwarded-Encrypted: i=1; AL+hErHIdgHfOtmEYlso6bGTX5GSLXTeg2tcKdOS7SqpIfKCb9IqgwReSQikm+8EUGn0s6BUmq9aUjJdPWGV6nFZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+M2DMf9DvdfOlv7ndeQ3TUUWoZVm2NvkQFUxdoGxUOozV6htPa
	2vqMn5IOIvIqYvP9UPfVhuowYURYR9jY50SVwhyXkshpriKnDVZRsRLuvYoUPuMhcxsTw7Ijkvg
	WmXyAvtLS9jD7L/N1bAYl9yR7huCGBA/foUW1dlBVhyYue+hHPpC/RQKz8Y4ebpp/olLC
X-Gm-Gg: AZFdTZdbL4FM0VIgYeupo3XOhpTTwTZcQCqly5V6A4VlNmmSaxucut0QAmLsVrijjRj
	Y2GtCMwO24mKWuNgUQuNYLOKhQb4vrs6HLihSvaxqO4G+g86qSkpyZAPd95gqFsuAkyymLf/5GT
	iYFIZjX8CWog8yTgB/j34peYEA9oOui57i3wkYttqYhKM2DkIYU2HT4ersU2e1kS+YMAynqXOCx
	kBUmyyPcRappOMHsyU/mp+lyQC783+ZnaW0EFYvNnJgQBKfZOGciTqOwRvnk72PzGsay0Y5JBXi
	5ESgP6dA58jsVSwU0Q1kCvQfAuhvnqcGdcHexw6hnNKnYetaDpc8B1R1hfNGM/FqKBr5O8rbM6G
	qbZ0lBrnBqPB1twUGH2hMlC/5XcfaatJ7QbMcGpMiMZbLWv5UXvjemnCTpY8dnQouvjfcIFTAt+
	G+wIXk
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740061eec.35.1796139258865;
        Tue, 01 Dec 2026 07:34:18 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740003eec.35.1796139257989;
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:51 +0530
Subject: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1058;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=916HZkghFAP93rS+Z12/kp/2/Tf4T1g4q6fUmpx0J94=;
 b=BvmPZfGMQLawjI3b8xfo4+qAdPz6MuFanP0GZbDc2prxtF/TP/4i4tt/Gf/oDePMpWGAB6Xia
 2+1qXlOK4d8DcT+Tf7xQLqJMasJBswCKMWpirbOAScspxoo0+45ifYF
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX94lDU9IUjnCl
 PYb71bPpYzwNCXK5jxhlfgAE4DjTzL96MVjNe8ELst4TbpIzOWC47JhAqwEoYpDeiKGCwxA39Pu
 M1HLnSQPUwBm8YgdioqaDSGY7Y9p3aBnIgQ3+cCZASJgGvawZlwirpyo4bdVZQo42dDoJycoIjW
 Pp9OdGkRKTKyHtoidg4Fms+kO5UCbwkDSg+QwVg075MHHUmxMNTN+LlSbxvTybftd1tM/x3K18A
 8jSA1vJEt5Ir8uYO5DQpewfzQ1t6rFIEtd5cevkldpSksaS/lIGq0TQI9KHlaTOjSq0sCZJktZ1
 k575A1xJ5emjVO1wFQTWpTyGYb5Tg0bbnoG7ArS4cA0RlIK606eMai0VvoQJh1OE+vyw8IJm02R
 EcPXJwuKLvspQ9bQIKGZzIoe+PihkAB+SfhJQTPPFazNoefx6VThz91YQslv7vwzXkF70rdb0mN
 1uVVH966mwQMm0i6lSA==
X-Proofpoint-ORIG-GUID: LzvSZaPLDAtUCS8MaZ4B4cy21bsHb9fG
X-Proofpoint-GUID: LzvSZaPLDAtUCS8MaZ4B4cy21bsHb9fG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1Ccvq2D0JEM8
 9vXPis4kz5LA0PXuamXtWJToS8Nz6UFokkOAZUzeOD1ezhALPn3lmSUTEf5ec+r4J/HxBA2fLpP
 DDnBG3Q7BDPZKDqDrnKjXu6IdsJpQoU=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8fc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=kG0iW9uiJ9BVmnksB5QA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..026de638ddcf 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3410,6 +3410,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gpucc: clock-controller@3d90000 {

-- 
2.34.1

