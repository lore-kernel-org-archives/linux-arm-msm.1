Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=QPHX0qFiF4/WcQNFAaaSHIOrEFhLRyYWMRwMzPnXwvsqCd8xLNYBZf/90VWq+4ukauqD
	 A/bzdw/VxYaMfBoyN+zSJGHV6uU3GHNLNM7gGj1a7/2hSMSoT3Pgf43dkl6Or9KxHCaG3
	 My9S+UgdwGdl59H8OZHGseQvnhAw5J9a1n/Tl3DS6nai6Zfer/sxTGJP1xG62S/TdBzWR
	 Ia+Xf6wMdh9N+6hd+3vmIENUnu2cJn/id92nJRpCba6mGUsqU5FGJTutspp7wLRvXwP7j
	 T7OAHL0I4qRlaKmUJFGh50QN9VfNslOEzhwSpZOmpuZ6moLattH+LLOujccUspv6Z2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=N5TFDoD/gjuDMPeHJqAhE9WYhi4JW7fN2EyW7OujNUhrxMt+XijqKCKTALo2wIHNUO8F
	 WE8/E4VT8TrFQZOppCOquSD0E7W3VWmlqByPr3uosV02OHKFf1iEsDO0DHdVSHcwMPZLu
	 9ouKvlLH4C+pszYz3A5fBhmXoAq3alVCTed6nH8GkGDAbI9ibpa6uf4pTqLW3x/xcaPp3
	 P0pXGvz6SY+rl9QnCwlO/fmSLqvAcSeu8fLK1fUhgxx/hP8h3u3LytUBCgWyGQvSch4b3
	 PSWMaev22fHSWC+s1QIanFRKCnf7A3JC196XSIwmSlU0yiJpYboS2lota5fC4K4sYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC589606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC589606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so275069f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=V659yl6l/+jBipS0i+6aVXjluZhcKAj8SZ6JL51h2aoV/dzHzPDNRJ2SAqXTiikB3Y
         2m1znAkdlu/zd4oToQuWkCjFBuGS/hRfLDz8QgjpS75e18e2/b8JzmWtM8PVcp4WhWB5
         n/Q0rvueSW+B2b2mh6zIuVHYmE1WWTFLRdkV40hXJNxO1s4yi9vilgGS143VV41GSrhy
         1+DU4nRrC90L619D/skKhxYwKemXwGJMTSMAJKyHnD7OssB3+YvDpQR7zcLQjHWZPRP1
         OTw/+onOLOLyM8KEpwm6dQo5v68jZ6yfkSNwX2uzjD+a1a9lPnr3Lj6aLwHxY3gLf6WJ
         bJfQ==
X-Forwarded-Encrypted: i=1; AL+hErGs054ktg8v2TQ2Cm9XifK8i/yVtjTsceLoBnLrgAzQYlTgwxX3TaU5TxqMCKqHzn0Y1vXOnhO7NlBKQF2f@vger.kernel.org
X-Gm-Message-State: AB4q+uGEdkAyN7187FeULzoeKpCEyP3fqE9Eve8KcC3CwnbrBPrrFqIK
	NFouxbyjGOeTc4y1NSrMCQYwsZwUEuQiuyNEqXT5EvdgBlp3f9m5DoiL
X-Gm-Gg: AZFdTZcidkpVGIr45OMT28SJMrnjLoq4OdVeauFpY029x4A6e5ylrIVUZ2MTzbVafXn
	BRNWcrP+EczCB/Zjf9AzCNCnXgFAI468R/XzWNx7KBT5Jh59EkVnd5MPf1SfL/nVc3E0yKPd69/
	6uarAotaDUHdzzx1MV0lX4JhR+SIWHH9zpuV4v8VQyzxSdfzvAwxlQtFrjo2346jFd5VIvMcwiL
	w9/x4671Y5viTlHG5qCgVy1xRzWYR4fB7OomQA7/2TxHtEPwEEW3FXOUYIObaJkPQBrqGf27ttO
	EPofzPVSWWXWa8gXqwdvS9oRxbJwFVKwYwEYKxOwc0wjGcRoOLjY7sGQaxS8RHr93uw6zB/FCsY
	06PgXt4j0JV4V9qnx18667b1H56rLoM3ns41fP7DPyVDqINupk/LFr2Q2Gm0GyIiX/V1mnXKzUE
	tGbrApVhkrS82W63Rca2/MhsZqWhMSGVRSyOnJYk7DD00ENPGKPS4R4KqouEBVZo7OqhwY2xT00
	5D0DZyLpKy4seP820O8DUlZIzBFnfrcym60FxPxgtg7EpGatqrsjJdGs2vy2bOfa3/q9rdaMoto
	dDOOJqDLkBjKsWWu2KjaX18BiRXmcePQkFEOliiuixZXQLc7YhSL0XEGrW+y1UuPQV7yjFZgc9u
	pxpb0FMxxuSFlbxjjhFIdAZMfiAEKPv7EAqF53FNSlhlVhdiAKWjnVwtu5hHkDV5GPHWWht/uNR
	+J7n1Knqj+uMWkJA==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

